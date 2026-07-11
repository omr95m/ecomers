// 1. أضف هذا الجزء في أعلى الملف تماماً:
plugins {
    id("com.google.gms.google-services") version "4.4.2" apply false
}

// 2. الكود الحالي الموجود عندك اتركه كما هو تماماً بالأسفل:
allprojects {
    repositories {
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