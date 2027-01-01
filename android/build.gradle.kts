allprojects {
    repositories {
        val localCache = gradle.gradleUserHomeDir.resolve("pos-maven")
        if (localCache.isDirectory) {
            maven {
                url = localCache.toURI()
                content {
                    includeVersion("org.jetbrains.kotlinx", "kotlinx-coroutines-play-services", "1.9.0")
                }
            }
        }
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
