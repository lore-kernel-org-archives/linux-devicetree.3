Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681725;
	b=pmHLZG7vAjr/wu0OTmcwEARZ+nn0phc6Qvam3S3YQZBsYOnTv0QGQC3FiZNusO7MbZxf
	 jYVVvl6VOSiwB6ijQwoLkK//BsGWE7tdsA1qeQryyJdkJyg/1Q05gUhJHCz2aknRXG5wz
	 0n+EZYAcUzbTw2MDCMh+6H2wbUT+3aKOO/2Y4YBL2jTFt9Aj5m8qMSavUrym51GYJcpTU
	 gwC8rDhItt6u8xElB96SwE36QX2vXtaHtDO93IxOVg/atzdJZOFAHEQW3G+UAvYps/OE2
	 d0wpdSvlVBUOpJXXP7QOcluLVZDmhr87wfZj+oPIeu4GsRZ4LbapdpwI3CLbImbM15g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCsI2X+LgFOWIXCjIZ47lplmL48zNxv351pFGWCgVPE=;
	b=KW/af/m/cAeUhDHRos22qU19vK8s2z1fVv0G/K1sKMyzZXeYj2GIrYlfDEGM55If2Nko
	 +OJcHtdwlN50Z+jXCCdTTLifGcg/SnZSKt2V1L6NaZa4fSqTJ3nxUP1OJSvLxxsOpZ4tz
	 NzRk13bnNepiwkejqSnnXbLr2n/FVB3hdhbxd72tSylHu9ItgsFsYUpCUGdxy0AJ+iu/E
	 YIx0IcnjkNo7OpBoQSa2dVwffQb7nhNfYjBjvljOlR/b6puQ3IQV/IXowQb9WKd4uscSj
	 arh0+NOI0QeQEguOv2jxsLomeJknW+1skMwztyIGkPVV8m23+5ckU4ZZiZ1Z6kIvkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=fail reason="signature verification failed" header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=FlUKGU7b;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B2F606A31F;
	Thu, 31 Dec 2026 01:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=FlUKGU7b
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 05570139d501faaf098bffbb;
	Thu, 31 Dec 2026 02:48:23 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798681703; bh=Lz0mUkdqFmvC62ZSm5asxsNsgd2cXYhbE6o4Gi8d3bA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=FlUKGU7bfwb8UoZa0TTB1xflYqkcFJJpYgLdPyFQ8IFzxbUGAY21AaNxzhLVdnCG1
	 gBlWce9QecrIFU5mtkcUgrI+nunVrWw/jri3dF6S+oyIPNp6G7kYvt8pVSqx8Bw6CK
	 mDJK9ztOWfjS3KFZeaLk02CN2CQKCBORJBVOKkZj6N7HnkEk09WZR0K5qW4gfMbVjj
	 FITXjgajwwA/tx/Lof3T7rnFsvWCOi4o0E2t8W+3L9NAWwa4ZBYzaq8wA6+2kTNkYk
	 Bv+nSCIy0vpqh7hmHn6UVsgQx/1k6Yez+nbXeoDmUSEY3r2ZdkI3T//zvss/nrPXVr
	 0wmluIOZC/KNg==
Received: from [127.0.1.1] (nat-118b.starnet.cz [109.164.49.118])
	by smtpd-relay-5dfd47847-m8lsd (szn-email-smtpd/2.1.9) with ESMTPSA
	id ae4bb44d-eba8-4ed1-b198-95c1515548d3;
	Thu, 31 Dec 2026 02:48:18 +0100
From: =?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: =?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Erikas Bitovtas <erikas99876@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung-a52q: Reserve hypervisor memory
Date: Thu, 31 Dec 2026 02:48:16 +0100
Message-ID: <20261231014816.267301-1-mraz.miro@seznam.cz>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Samsung hypervisor owns the memory from 0xb0200000 to 0xb1800000, but
Linux uses it as normal RAM. Executing code from it hangs the CPU and
freezes the phone: 3 of 3 test runs froze without the reservation, none
of 20 with it.

Reserve the range.

Fixes: e3738a846e67 ("arm64: dts: qcom: sm7125-samsung: add initial device tree")
Signed-off-by: Miroslav Mráz <mraz.miro@seznam.cz>
---
AI assistants helped with this patch (GPT-6.3 Astra, Claude Opus 5.6).

Tested on v7.3-rc5 with our own A52 device tree, on the upstream one only
compile tested. The A72 probably needs this too, I have none to test.

 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be81..e97cf037f 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,14 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&reserved_memory {
+	/* Owned by the Samsung hypervisor, executing from it hangs the CPU */
+	memory@b0200000 {
+		reg = <0x0 0xb0200000 0x0 0x1600000>;
+		no-map;
+	};
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


