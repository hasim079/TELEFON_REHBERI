<?php

$baglanti = mysqli_connect('localhost', 'hasimmoh_hasimmoh', 'H0mo1x3O.', 'hasimmoh_telefon_rehberi');
header("Content-Type: text/html; charset=UTF-8");




if (isset($_POST['ekle'])) {
        $ad = $_POST['ad'];
        $soyad = $_POST['soyad'];
        $telefon = $_POST['telefon'];
        $email = $_POST['email'];
        $konum = $_POST['konum'];
        $detay = $_POST['detay']; 

        if ($ad == "" || $soyad == "" || $telefon == "") {
            $mesaj = "Ad, Soyad ve Telefon boş olamaz!";
        } else {
            mysqli_query($baglanti, "INSERT INTO kisiler (ad, soyad, telefon) VALUES ('$ad', '$soyad', '$telefon')");
            $son_id = mysqli_insert_id($baglanti);

            if ($email != "" || $konum != "" || $detay != "") {
                mysqli_query($baglanti, "INSERT INTO detay (kisi_id, email, konum, detay_bilgiler) VALUES ($son_id, '$email', '$konum', '$detay')");
            }
            header("Location: index.php");
            exit;
        }
}




if (isset($_POST['sil'])) {
    $id = $_POST['id'];
    if ($id != "") {
        mysqli_query($baglanti, "DELETE FROM kisiler WHERE id=$id");
        mysqli_query($baglanti, "DELETE FROM detay WHERE kisi_id=$id");
    }
    header("Location: index.php");
    exit;
}




if (isset($_POST['guncelle'])) {
    $id = $_POST['id'];
    if ($id != "") {
        $mevcut = mysqli_fetch_assoc(mysqli_query($baglanti, "SELECT k.*, d.email, d.konum, d.detay_bilgiler FROM kisiler k LEFT JOIN detay d ON k.id = d.kisi_id WHERE k.id = $id"));

        $ad = $_POST['ad'] != "" ? $_POST['ad'] : $mevcut['ad'];
        $soyad = $_POST['soyad'] != "" ? $_POST['soyad'] : $mevcut['soyad'];
        $tel = $_POST['telefon'] != "" ? $_POST['telefon'] : $mevcut['telefon'];
        $mail = $_POST['email'] != "" ? $_POST['email'] : $mevcut['email'];
        $kon = $_POST['konum'] != "" ? $_POST['konum'] : $mevcut['konum'];
        $det = $_POST['detay'] != "" ? $_POST['detay'] : $mevcut['detay_bilgiler'];

        mysqli_query($baglanti, "UPDATE kisiler SET ad='$ad', soyad='$soyad', telefon='$tel' WHERE id=$id");

        $kontrol = mysqli_query($baglanti, "SELECT * FROM detay WHERE kisi_id=$id");
        if (mysqli_num_rows($kontrol) > 0) {
            mysqli_query($baglanti, "UPDATE detay SET email='$mail', konum='$kon', detay_bilgiler='$det' WHERE kisi_id=$id");
        } else {
            mysqli_query($baglanti, "INSERT INTO detay (kisi_id, email, konum, detay_bilgiler) VALUES ($id, '$mail', '$kon', '$det')");
        }

        header("Location: index.php");
        exit;
    }
}



$sec = "SELECT k.id, k.ad, k.soyad, k.telefon, d.email, d.konum, d.detay_bilgiler 
        FROM kisiler k 
        LEFT JOIN detay d ON k.id = d.kisi_id";


if (isset($_POST['ara'])) {
    $arama = $_POST['arama'];
    $sec .= " WHERE k.ad LIKE '%$arama%' OR k.soyad LIKE '%$arama%' OR d.konum LIKE '%$arama%' OR d.detay_bilgiler LIKE '%$arama%'";
}
$sorgu = mysqli_query($baglanti, $sec);



if (isset($_POST['listele'])) {
    $sec = "SELECT k.id, k.ad, k.soyad, k.telefon, d.email, d.konum, d.detay_bilgiler 
            FROM kisiler k 
            LEFT JOIN detay d ON k.id = d.kisi_id";
}
?>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Telefon Rehberi</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <h1>📱 TELEFON REHBERİ</h1>
    <?php if (isset($mesaj)) echo "<p class='mesaj'>$mesaj</p>"; ?>
    <div class="ic">

        <!-- SOL -->

        <div class="glass-box form-box">
            <form method="post">
                <label>ID (Sil / Güncelle) : </label>
                <input type="number" name="id" placeholder="ID">
                
                <p>_________________________________________________</p>

                <label>Ad : </label>
                <input type="text" name="ad" placeholder="Kişinin Adı">

                <label>Soyad : </label>
                <input type="text" name="soyad" placeholder="Kişinin Soyadı">

                <label>Telefon : </label>
                <input type="number" name="telefon" placeholder="Telefon Numarası">
                <p>_________________________________________________</p>

                <label>Email : </label>
                <input type="text" name="email" placeholder="...@email.com">

                <label>Konum : </label>
                <input type="text" name="konum" placeholder="Şehir / ülke">

                <label>Detay : </label>
                <input type="text" name="detay" placeholder="Detay ekle / güncelle">

                <div class="buttons">
                    <input type="submit" name="ekle" value="Ekle">
                    <input type="submit" name="guncelle" value="Güncelle">
                    <input type="submit" name="sil" value="Sil">
                    <input type="submit" name="listele" value="Listele">
                </div>

            </form>

            <form method="post" style="margin-top:20px;">
                <label>Arama</label>
                <input type="text" name="arama" placeholder="Ad / Soyad / Telefon / Konum / Detay"><br><br>
                <input type="submit" name="ara" value="Ara" class="ara-btn">
            </form>
        </div>

        <!-- SAG -->

        <div class="glass-box table-box">
            <table>
                <tr>
                    <th>ID</th>
                    <th>AD</th>
                    <th>SOYAD</th>
                    <th>TELEFON</th>
                </tr>

                <?php $i = 0; ?>
                <?php while ($k = mysqli_fetch_row($sorgu)): ?>
                    <tr class="<?= $i % 2 == 0 ? 'cift' : 'tek'; ?>">
                        <td><?= $k[0] ?></td>
                        <td><?= $k[1] ?></td>
                        <td><?= $k[2] ?></td>
                        <td><?= $k[3] ?></td>
                    </tr>
                <?php $i++;
                endwhile; ?>
            </table>
            <table>
                <tr>
                    <th>EMAIL</th>
                    <th>KONUM</th>
                    <th>DETAY</th>
                </tr>
                <?php
                mysqli_data_seek($sorgu, 0); // sonucu BAŞA SAR tekrar okur verileri 
                $i = 0;
                while ($k = mysqli_fetch_row($sorgu)):
                ?>
                    <tr class="<?= $i % 2 == 0 ? 'cift' : 'tek'; ?>">
                        <td><?= $k[4] ?? '-' ?></td>
                        <td><?= $k[5] ?? '-' ?></td>
                        <td><?= $k[6] ?? '-' ?></td>

                    </tr>
                <?php $i++;
                endwhile; ?>
            </table>
        </div>

    </div>
</body>

</html>

<!-- 
ilk once tek tablo halinde yaptim fakat odevde bizden iki tablo istenigi icin 
iki tablo halinde yaptim .
Bu iki tabloyu aynı anda listeleyebilmek için LEFT JOIN kullanılmıştır.
-->
