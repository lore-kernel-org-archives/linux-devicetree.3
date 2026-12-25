Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237608;
	b=elJ95dwtyP3QffPfx+9nFZYPEa67MiYKl9wjafaS15hHMWi1CazgGIExuuum90ePF43u
	 qfSOxFA/ueY8Z2snZ/8ftLZ1yQR1dLqWHCUh24VHDVctCGLB4ci8K2H4LpIsxSMby0Yqa
	 wHWqKtV3eSRblfqfA8/do92vWnM3AkGjnpW/UN+Ys9LxqA+Lyv+2YT7wdtPAb3hwQHzhM
	 Xg88a2fWB2FlaEX23TjpeehV+ejG2k8W1+VASd5dF+S2acztv1tZlu87tbiQesIsU1Z4l
	 w965lh9FsQu6AjJfduDmHaOHDHd9IYIAqpgT0IXB7tLWX2IFj5GruENDMQGTTgNOj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237608;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=NeKYCatfLYDDzQ0c+KkumMqiTspjU+ClzQmL5/X3yJE=;
	b=nFKbrM6gQ48m2ke9IHfsJ2mGoFN0YNiEcRAlEecpCBOBiCHzyyoQodc6CwufoKc4yhso
	 yyEU4wG0j1wBOu+hbpwt5htT+f0If4HyS4FjRawt6VOP9rJ/ErfGlMSfmTsnSu6gkS+91
	 0fHH5aSQ7rcG47nHPReCogSbhDbNvBihIA0l9NXCS3PWiJCd2+SMSZSNdacKEHA31C1jz
	 H9GNAedXEBhh1HBGcYDMDdwg+G2vsGOENbRBbh5m/Z5YAsheMIU9B36qugcg4hTwY+Zqe
	 NEOeARPAlLPnBtOFxnBXFIUyvFxHNXgat41OQummNkfkFD6LZ0wXc41+/WWvRWZCy7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=k1qjb1RH;
	arc=none smtp.remote-ip=212.227.126.131
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EA6606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 22:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=k1qjb1RH
DKIM2-Signature:  i=1; m=1; t=1798237606;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:LvnRgMUyWc3HTPmBBuAfF4HTPuEp
   4lqjJEnktUQ0159GSvwFv/NYu6AeGYt8l9mFPxQuoy1el1EnpnTP91QaWs/zho71CooO2A7b8AM
   ZB6VbWiBahMn8kufdsmtv8TaGSv7Jwr5Bk9gKjlGVNg5hchYQ0osHMkLsegotBiOj0rOGclc6H+
   2BI1ERCJMPEG2m/kG+NrjAQaPe/bhsUzKEWtxpZP1Nb2v/BKFodhWn1f8fEE2Nn1IaC16WSvmAE
   /i7vHSMRXxtNpIE2Ryfb3zqbg2+Ma/0eNhhraR1W5hayygWY1LFarIUbUyK2LfMXqNEv86XsWS7
   Qx0rGlgB9mPA0A==;
Message-Instance:  m=1;
 h=sha256:
   uXa7/CEvs+0yddNFGuKWitaYuvI24i1WdM11Jmjyfqo=:
   0JMHCR/Oa+iUW3DTGAH4lRpXMeBeVNeYWODeB1BEDt4=,
  sha512:
   1mpFmPSaRuvbT++KEHSexWIgB97I7TMHcBzYEjH0K0QHV24XRVbNZpe/DwWD/VYKOFUENJe26Bu+lsmrITHF4A==:
   JTxvMFR9Qi0OFDpn09rdWOmINKPt3wyOCVyf2GfGNtHiCh/J+t3PvC6+eskdGd0FRsmU6em8kAwDSpp1NbN+8g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237586; x=1798842386; i=jonas@jonasjelonek.de;
	bh=NeKYCatfLYDDzQ0c+KkumMqiTspjU+ClzQmL5/X3yJE=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=k1qjb1RH7z5DHBE3EYlRiaStfD793wGcCGhun9n0Sv/R3ucDjyuboMD/s94KyCz2
	 eoH5P/je4At+2GvKCvDV7/2DnWLuh50bqFVjzqJMNk9Pjm0dOVqfZhkQdXXG8Lbto
	 Vnul018Dw4obeEBePAWT0SIEcOYVUTEP57m0xbc2i1RiAfQ2Dc36CjEh0+thEDXt2
	 K+3r4jf12ZOJIJGOTvVm0bhFtwxMxVAmPYaKBK4hniKKQl8fVEimi42usbnDGmah7
	 05DJ6pOHYEBVh4RADd+idz7lU7HAbiaU6x4ezudJHe1m/grpXpRFewLflOp4LHXYd
	 MZvAPkgp+ExjUtkdpg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MaHOX-1xtVIq3giz-00Z3KS; Fri, 25
 Dec 2026 23:26:26 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v3 4/9] i2c: rtl9300: remove unnecessary casts from OF match data
Date: Fri, 25 Dec 2026 22:26:06 +0000
Message-ID: <20261225222611.470496-5-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225222611.470496-1-jonas@jonasjelonek.de>
References: <20261225222611.470496-1-jonas@jonasjelonek.de>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n4/m/VWtNSpBibo7G6q6/zeGBc/8uOrRuZBLH2EJuLmSmFLWX4R
 h60JAicOv6r8fAgS08xrL3oZTyeRT6IcSCMhxRENENjEUm8SzHyqdJW49Qe2duD7BfuCmQw
 lOIL+P+i2GQgYiDU4HuML7yVMMBru82FemrpcQ6WLJKZu6H3NFHBPsgc0TJM36uCFt15jVs
 0RPePI9EarCFC3dpxs2Bw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:UGMtgt+37dY=;uA42vASUpFU4NhFOy8JMpsiVB3U
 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

The OF match table stores const driver data in a const void pointer.
Casting each address to void * unnecessarily discards const qualification
before the assignment restores it.

Use the implicit pointer conversion instead, preserving const qualificatio=
n
and avoiding redundant casts in future match entries. No behavior changes.

Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index d7c89024355f..0eabbe434185 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -648,15 +648,15 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c=
_drv_data =3D {
 };
=20
 static const struct of_device_id i2c_rtl9300_dt_ids[] =3D {
-	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D (void *) &rtl9300_i2=
c_drv_data },
-	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D (void *) &rtl9300_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D (void *) &rtl9310_i2c=
_drv_data },
-	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D (void *) &rtl9607_i2c=
_drv_data },
+	{ .compatible =3D "realtek,rtl9301-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9302b-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9302c-i2c", .data =3D &rtl9300_i2c_drv_dat=
a },
+	{ .compatible =3D "realtek,rtl9303-i2c", .data =3D &rtl9300_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9310-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9311-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9312-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9313-i2c", .data =3D &rtl9310_i2c_drv_data=
 },
+	{ .compatible =3D "realtek,rtl9607-i2c", .data =3D &rtl9607_i2c_drv_data=
 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, i2c_rtl9300_dt_ids);
=2D-=20
2.53.0

