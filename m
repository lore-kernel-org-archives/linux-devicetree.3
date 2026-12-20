Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809009;
	b=SvBEuNw4Yl35fhlvPQ9k5FwIDkT0o6H8mFHvl3FafL1i0JTclAzKISgMbqwgFcMvWuw4
	 jLvvzunP0+tMdI0wWLah06vEoJQUbIkFBs/1/UJakE3GIzDN+X/ER98AQ0sYDYU2AH8Th
	 4YCNRPH6YJjFI29xyi1QBMfHHzXnnfibhEGWfkiruU/RxzWr0JzyzR6Y8Wo1iLQnlPq+y
	 H90apVo8EheGng9u0L6Ny23fDah6Roc/fYXaN5fjL9liBpB5rgGtIT2U7H9ZQufjAT6/a
	 VmpqdrgLIo516kNoVyqJmfOKQQcbXOJv3UxKZ33Q461+XNuIR25jDYBUxCCsKXSMtbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809009;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=6m5Zk8EOvA+qPh0X/UPlBga31QLiUHNXuYyRGZYGj7I=;
	b=NjlKnHMbX7i3nnwL4E8AHfkuS/zsMF5AaKrnug1TycwiHpWpUPg6e6pX29O46ZBmxDq6
	 gbCgh7jExrvraJFMxo90t0P/OWeev841vW3PjMzo9hW+gdLcqjj8Bq3qKGBEbH59XYeUO
	 ZNq3fCWV9UwH2B5hIpX+EUC9jpyEmqOaIoyzikNRw+TpO5ggQYXTr3OKR0LOUjI6EUpcx
	 K264w3FhVzCOjU9VrD6ty0CMNl6timANoZN3LPiQWnAMLn2TjybRjGl/YM2gZZJJlOQ8E
	 HaD69pBv51ou/T867KJC/VmCZw0bo/fMucxZfK6LabyvFPSoFzn2qMdxN8wCS/9eVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=GPCpWx96;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3722606A334
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3722606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=GPCpWx96
DKIM2-Signature:  i=1; m=1; t=1797809007;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:YHXMHgvE0YZ1lysBQT+IF2FFW6mJ
   k/zVYIjLWddjaTj3dWMymJ6PVrq9Y8AZdoCKJrW8eCM51UUeNjUSIqsYHMf53x9OdQXwMTkc8Jl
   2C9Qb47EhLy5w3FJlHFNiTF6IoQyCqu6KP9B58VNMb6lLhkJa6eydRFLHR3tGN+31987pZVxrsk
   1HVWEInKujJsaqXxvDatRbeKu3fZFx1yG9+f8buH8ybjx77ANM4+jH2OdNXFbj2EgSFbc1s2pcb
   ITD9qGmhNeGV/aNj76I/U4MBV7v4W/E/2BulYA8CN4dWA4scraUHhyNI772b4qToicaFXtKTBzL
   cnAYQbCjiE28kg==;
Message-Instance:  m=1;
 h=sha256:
   7P0w6bVlAJM31AVsHfAdNyLBymMd1El9SvGPPorxoO0=:
   otrvrL2cFl6kqnKA35A8Q70SZ0WOAwz79Rmu2WVspXg=,
  sha512:
   0uy35reKp6upuRjyIZQ98hFJkCLye1193HqvY53z/jeHjLbeTaQ/mZOmjH3AYtQjuN4E+2PE1hfGoFztcD3cIw==:
   2q+1bNCZOqqXkgM37b6/WGHPTkrkmtJV2FOTG/nMjn7G3TFF/zKJrcCBOUB45Va23y5SaWQYE8fs5ED1dvvsbA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1797808995; x=1798413795; i=jonas@jonasjelonek.de;
	bh=6m5Zk8EOvA+qPh0X/UPlBga31QLiUHNXuYyRGZYGj7I=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=GPCpWx96jTzwujghL4hurHvtzfskikpOv0iHGyS6G0dqfdotrG89iyzniDirGBcB
	 ySEfIw04HU6ahzqb1erfQTCncfifeQwiBLJ4kWvCBI0HTsvDha/t/E8swZMwZNMRN
	 cidIRfeIh26INKiexUNGWPrO57TSjzwocUW8VmQ46NWPePuUl/YZBLvPQZH8aQRR7
	 ScK9EKmbzotM0AhaANNd+a6wPnBO/LOZGoSq+MgMp0KZrhZGR0gMLjlYVXqom7/hB
	 L8ALdRZxZ9yzs1dxEJvcJNQCPSvYgq72rVB6K1I+iRvdoUu4b31DeEGPSgGsCxHCU
	 /6JSr4GNbIA20ENNjQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MMp08-1xy3Yl09wK-00LWic; Mon, 21
 Dec 2026 00:23:15 +0100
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
Subject: [PATCH v2 4/6] i2c: rtl9300: remove unnecessary casts from OF match data
Date: Sun, 20 Dec 2026 23:23:03 +0000
Message-ID: <20261220232305.2548219-5-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220232305.2548219-1-jonas@jonasjelonek.de>
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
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
X-Provags-ID: V03:K1:NR1eQnnGPjPeNHCj+LFX4sytn2P3JQaaMczdfRKOkS/xkMqKk7n
 JvPEoYvv20aGPFntLqXeB80IsHuqDzKDGoDPSIdaXtIgo8nL/j+KOnhMa11PiWFCqEQWqn8
 mybUW+A+YtnW02yGrrPkaEhQdd8nT1LJTD/wCGtTMVlqbPS7ZN96qyD4/p+nqJg2D2F0/Dg
 1j39RTtEuvFmXhh6Ef6CQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:RuMEhWTVY88=;GXyou4nizx5R1xH0ugi9CW9YaEK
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
index 39186d127ede..5c2e22cf696a 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -658,15 +658,15 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c=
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

