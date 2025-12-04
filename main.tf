terraform {
  required_providers {
    linux = {
      source = "mavidser/linux"
      version = "1.0.2"
    }
  }
}
provider "linux" {
        host = "192.168.1.190"
        user = "root"
        password = "redhat"
}
resource "linux_user" "myuser" {
        name = "Tuser"
        uid = "34567"
        gid = "1000"
}
resource "linux_folder" "testfolder" {
        path = "/root/unnati22nov"
        owner = "harshal:wheel"
        permissions = 700
}
resource "linux_folder" "swanandfolder" {
        path = "/root/swanandT"
        owner = "root:wheel"
        permissions = 700
}
