<?php 
$servername="localhost";
$username="root";
$password="";
$dbName="gestion_YouShop";
try{
    $conn= new PDO("mysql:host=$servername;dbname=$dbName",$username,$password);
    $conn->setAttribute(PDO::ATTR_ERRMODE,PDO::ERRMODE_EXCEPTION);
    echo "Connection established successfully...";
    $conn=null;
}catch(PDOException $e){
    echo "Connection failed:".$e->getMessage();

}


?>