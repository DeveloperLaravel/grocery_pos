param([switch]$CheckControls)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$root = Join-Path $env:LOCALAPPDATA 'GroceryPOS-Issuer'
$credential = Join-Path $root 'password.dpapi'
$vault = Join-Path $root 'issuer.vault'
if (!(Test-Path -LiteralPath $vault) -or !(Test-Path -LiteralPath $credential)) {
    [void][Windows.Forms.MessageBox]::Show('لم يعثر البرنامج على المفتاح المحمي لهذا الحساب.')
    exit 1
}
$form = New-Object Windows.Forms.Form
$form.Text = 'مفتاح إصدار التراخيص'
$form.RightToLeft = 'Yes'
$form.RightToLeftLayout = $true
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false
$form.ClientSize = New-Object Drawing.Size(610,225)
$form.Font = New-Object Drawing.Font('Segoe UI',11)
$label = New-Object Windows.Forms.Label
$label.SetBounds(16,12,576,54)
$label.Text = 'اعرض كلمة المرور في مكان خاص. احتفظ بنسخة احتياطية منفصلة عن ملف المفتاح. تجنب النسخ إذا كانت مزامنة الحافظة مفعّلة.'
$field = New-Object Windows.Forms.TextBox
$field.SetBounds(16,72,576,34)
$field.RightToLeft = 'No'
$field.ReadOnly = $true
$field.UseSystemPasswordChar = $true
$reveal = New-Object Windows.Forms.Button
$reveal.SetBounds(16,119,278,42)
$reveal.Text = 'عرض لمدة 30 ثانية'
$open = New-Object Windows.Forms.Button
$open.SetBounds(312,119,280,42)
$open.Text = 'فتح مجلد المفتاح'
$close = New-Object Windows.Forms.Button
$close.SetBounds(16,172,576,38)
$close.Text = 'إغلاق'
$timer = New-Object Windows.Forms.Timer
$timer.Interval = 30000
function Hide-IssuerPassword {
    $timer.Stop()
    $field.UseSystemPasswordChar = $true
    $field.Clear()
    $reveal.Text = 'عرض لمدة 30 ثانية'
}
$timer.Add_Tick({ Hide-IssuerPassword })
$reveal.Add_Click({
    if ($field.TextLength -gt 0) { Hide-IssuerPassword; return }
    try {
        $bytes = [Security.Cryptography.ProtectedData]::Unprotect(
            [IO.File]::ReadAllBytes($credential), $null,
            [Security.Cryptography.DataProtectionScope]::CurrentUser)
        try {
            $field.Text = [Convert]::ToBase64String($bytes)
        } finally { [Array]::Clear($bytes,0,$bytes.Length) }
        $field.UseSystemPasswordChar = $false
        $reveal.Text = 'إخفاء'
        $timer.Start()
    } catch {
        [void][Windows.Forms.MessageBox]::Show('تعذر فك الحماية. استخدم حساب Windows الأصلي.')
    }
})
$open.Add_Click({ Hide-IssuerPassword; Invoke-Item -LiteralPath $root })
$close.Add_Click({ $form.Close() })
$form.Add_Deactivate({ Hide-IssuerPassword })
$form.Controls.AddRange(@($label,$field,$reveal,$open,$close))
try {
    if ($CheckControls) {
        if ($form.Controls.Count -ne 5 -or !$field.UseSystemPasswordChar -or $field.TextLength) {
            throw 'Unexpected dialog state'
        }
        Write-Output 'Protected dialog controls ready.'
    } else {
        [void]$form.ShowDialog()
    }
} finally {
    Hide-IssuerPassword
    $timer.Dispose()
    $form.Dispose()
}

