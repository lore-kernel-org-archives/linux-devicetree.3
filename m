Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896719;
	b=ytXMD7sHgOpd6art50TbaPLut8IEntTsJQwnJjlopaxdmoQsHobXK09EjhwzCb/r9Rb1
	 FBKufb4BpdqkGqZNoV0KWHqAi8dj5jloK9qhl5+oVW22OW9DRUdThgOlzS0y8Jz1wMp9K
	 T0cImiKCFoIPE0Bo1YZfEfiEIV2Fivamtrzluj4GCK8568WrXF3qwMZ7iBNdPYK87XIrZ
	 M1lUnFEjPIncODhHyTFYZxoc+vMSmkmAV8yZDnz6WqlpeCEYjvhpCChpnyNP366JQmEey
	 pQW/VgAQlOVPr7llNPn7Opf9Q9Lyz5pocR8y7pPJD8qaLeDTX4V+5D1eq+t2OcMqXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896719;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=3AMLjmtyULdKKn4wEMf/f1LAAQR66NDNE4MTZ7alCgw=;
	b=syjdzNARbXXxLVQ3y3oCLK4UyezCqWiAyHYqR4oDisRw9pZZKDk91Zr3CfjMZrM17E0G
	 iuRke59TCtscbdJBWMMXqgstE8U7tepOExStYYIHVTN6jr2JYUZnR0Z+w6PbAJFlJUN3K
	 XNRintPDWWamYS9QI39UoSkmzj4b8ZkqfmlXLO/x0TRuxlz4OXO1FJfzwyJI4B/FWlqhp
	 QLPj83e9AeKAdMAmtaRWsd5lz/RvRb3HPClyxHKtErmWps0M25Fis3CsQoE5uUfCHWvto
	 lyBay03sJg8yKhMBc2TbHd8DxLOV+1JYHu6a8LjEhqwY7BQXrC/wDhZtQsG9BXswvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=FSd+Ucsi;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=WHcEnm9K;
	arc=none smtp.remote-ip=23.251.234.60
Received: from e234-60.smtp-out.ap-northeast-1.amazonses.com (e234-60.smtp-out.ap-northeast-1.amazonses.com [23.251.234.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28A606A683;
	Sat,  2 Jan 2027 13:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B28A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=FSd+Ucsi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=WHcEnm9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798896718;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=tGc9b36/I8tC4ylzn6EtjQUOWonKrUMonuswWJnNxrs=;
	b=FSd+Ucsi0mEkf2YGEfcmPWQ7EGar0byFkhFioPcAUkneCIaEzaAYjyTbwflFeXo3
	dTCD2iMB5+eVQ600JEDmmHmffS+b0Gh/IKCoKa4EAHlaLVIcZcWXSd5og9ZNeKHanI+
	ozjeiQ4G5KRTiEGX4OaFiXT2MSXPQ42b5ObhZlyM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798896718;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=tGc9b36/I8tC4ylzn6EtjQUOWonKrUMonuswWJnNxrs=;
	b=WHcEnm9KW6mh9MRNS9mzWL2RWXvoFGucS10d7MuLE1Blqw1tt/XWuPFat7b6WtSV
	Iq5aZ1pCzy+c6llQ3IbKUlwH+iX5VE1Tv5mgtCh65JkCczJ7TfIxTyYVoXCqRsrFsbG
	CTaJ4LIlhXzXI7KlABWtdgYeN9MSAnOEEax47s1s=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] arm64: dts: qcom: microsoft-romulus13: Enable the
 touchscreen
Message-ID: <010601a2d6998fec-7e7b58c7-e635-4d8d-9e0f-3299cd072b6d-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 13:31:57 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.02-23.251.234.60

The 13.8-inch Surface Laptop 7 has a HID-over-I2C touchscreen at
address 0x34 on QUP1 SE0. Its HID descriptor is at register 0 and
its active-low interrupt is wired to GPIO38.

Enable I2C8 at 400 kHz and =
configure the interrupt pin with a pull-up
so the I2C HID driver can =
enumerate the touchscreen.
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
Changes since v2:
- Rebase and drop the cover letter. No change to the DTS =
diff.
  I could not find the node in Qualcomm for-next or linux-next.

Changes since v1:
- Drop the reset-gpios binding change and GPIO31 reset =
description.
- Configure the GPIO38 interrupt pin with a pull-up.

v2: https://lore.kernel.org/all/010601a0f11b66f4-60579998-13bc-4174-93cc-c5=
338145611e-000000@ap-northeast-1.amazonses.com/
v1: https://lore.kernel.=
org/all/010601a07a6500d7-57284739-a505-4dc0-b12e-f92177607374-000000@ap-nor=
theast-1.amazonses.com/

Touch and multitouch work on my 13.8-inch X Plus =
machine with this
wiring in a local tree. The device enumerates as =
1FD2:3001. I compared
the touchscreen wiring in both Romulus13 DTBs with =
the live tree. Both
Romulus15 DTBs were byte-identical to the unpatched =
build.

With an arm64 configuration enabling ARCH_QCOM:
  make -j1 ARCH=3Darm64 W=3D1 CHECK_DTBS=3Dy \
    DT_SCHEMA_FILES=3D'input=
/hid-over-i2c.yaml:pinctrl/qcom,x1e80100-tlmm.yaml' \
    qcom/x1e80100-microsoft-romulus13.dtb \
    qcom/x1e80100-microsoft-rom=
ulus13-el2.dtb

I used OpenAI Codex to rebase the patch, draft the message =
and run
the build and DT checks.

 .../dts/qcom/x1e80100-microsoft-romulus1=
3.dts | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus13.dts =
b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus13.dts
index eb7580dd9684692067f1e8000ca32930478c1178..39a5b3e1e02bca71e10118bf811=
499f09292ac4f 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romu=
lus13.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus13.dts
@@ -11,3 +11,29 @@
 	model =3D "Microsoft Surface Laptop 7 (13.8 inch)";
 	compatible =3D "microsoft,romulus13", "qcom,x1e80100";
 };
+
+&i2c8 {
+	clock-frequency =3D <400000>;
+
+	status =3D "okay";
+
+	touchscreen@34 {
+		compatible =3D "hid-over-i2c";
+		reg =3D <0x34>;
+		hid-descr-addr =3D <0x0000>;
+
+		interrupt-parent =3D <&tlmm>;
+		interrupts =3D <38 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 =3D =
<&touchscreen_int_default>;
+		pinctrl-names =3D "default";
+	};
+};
+
+&tlmm {
+	touchscreen_int_default: touchscreen-int-default-state {
+		pins =3D "gpio38";
+		function =3D "gpio";
+		bias-pull-up;
+	};
+};

base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
