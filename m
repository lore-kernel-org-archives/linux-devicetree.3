Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460180;
	b=LxxMrCDxnb3lEy1g+dK2i3oUx7ZbB/HE1XqgNqYziKFLPBE/dpH41jmG5inpq+NbfrB1
	 TGqpVyuSdxASkMtGcxmQRHbLb7JR4RVE6g1JXHn8qvTi58nAILmeWjr/QB46IO0Y22c6A
	 9cEah1MULNjyXKcSXdLA2M72HjCSBNN8jlBl/w7PVdJkXA8fU2od3p2sVBfJCVHyyUrJl
	 P0xYJMIrdMpT/DBqGIxgXLi+mNDdtyFuXhJqKYu3PsAy0FHMkmVe9Ua5PppfvcI0t5lU9
	 fDr2QjyETX2v+Fq8Wa7MiX+ktzcrF0WkaWiirdfIVo4Plh0GIrhlqPYSMTQrHnwDW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
	b=oyPtf996ljNK/BoXkd1Y4XYNl32q59lVKRVogXuDXjwhPpoVe1FDel5pMw7d9DSLh0d5
	 TgU5lQvvrl9S6T34uO0G1/IUIS2uYAwVBS56p02J122Pu7AoOwRhfmbpb1alS3RpooAvD
	 ucDnC06NhUm8XBU7CCwS1yoNHk7SbLpeUiwijUgauMZpEvGCSTtdijjbJZwyMqu6hpyV0
	 WzqoVHBdaLLA+RZAfVH5s+I274/okjpsUzknN/5+3lxm8K6aSrpz+6iB0hWX+bT8LQax+
	 qSlHR/Vp7jlYV7lBT0S1vhi7yBnF867mpJNyir0zQ0T8k/wVBV3rmYA0WP/w39Ors4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXFpyRlR;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C04606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXFpyRlR
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so882148a91.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460180; x=1797064980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=oXFpyRlR+XMYd89DUePofsgB9d6uhXGEwkhXffQKaIRqL0mrdmBPWARNUmP7mX1LLB
         dXXdq6L1xxTU0Imq41KcfyBvAd5d2HbYRf38SAcjmgKLfcMpHFiwnE/T9V8otdGKcCQd
         k+SQAJt8vf7WBmNUrQQ0HNzyxlnVPSMBg5H+af/IWiyyis3bWQYO79oK31EZu5aGasRG
         kevcc871y/qeFmMNpX1Tk77IhZwHyv0wKkmyhYoL7HXz0JUvZKBhBfQMTLOMDaWHHsv+
         dUge76tVvXZCw0cutw9Dwwu9VUAwX50yGB419cnAgP9HPFg6uQcDXgUTBoZH4moOJzxD
         M30w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460180; x=1797064980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=HoTYNElvFMRLn7worNp19yBfJZJ4rCQoszTL3xLEk/fc+vrcu+6MBWgVn91eA221OO
         Ol+z95LkSRMsTx5kmkwjQ6hz1EeVl36Vo1EAt1Xy3ayQHfoWmFrId/BSfwnk32qJg8wQ
         2A67oA/L3Yw4jT1kXZszu0wdf5HewJLRh6L54njh7xv42QsSmXJkdcPQfKliWsGNweZN
         ztC6gPADVL/eOQu8JardnQjx7rkMXLU9b4kh4qYcdAbGUhvTbXrBROuC/3Ifp9gu/sY9
         AfvCAE+uHCHs+EL+B8gPN1qgpJUJDWraARn3U7viG4Ulb9cO9Bd4ikjOP8p/klmJUDuY
         kLfA==
X-Gm-Message-State: AB4q+uHLBVxq/699T3aT3xtAUBAVRgLD9GgTJ9Gh+OWwvUZtpKtD4Od6
	Y+ycypONVvUHO9Pv/OLwcQTuyiOA3sk/PgRr15tKOwdyWYwwN+3szyhg
X-Gm-Gg: AZFdTZfu7ag3TDj7chq9s8ITou6rFgYtmVoSVq2X/x9wbvFENDiJ/gYlAgvdLDNWmkz
	RGX1pfdNzqe/gOFLB68utM9xa8T0SZBlgwRWXwiJdbBai32HofYKtRKi1WXgVjHxa1+Kve9bd84
	Qm/mvteffQB/9wJQiPb+B1aDEwpHluIadrQvPhjU0GOt9bnr/1oRGv4JX0e4aqkRhUJaiOVLbKe
	XMIBx3qVVQgnAWsT1QuMNDVJp6m/NPUOJHHd2GdD2lLPoS25N2FiitnCUg2Wx4jJs1mHc9/vXS6
	Np3QJB8TXB7xb5IgXE93lM/TUkF7YcdVwshLcy3U+myV2WGhVpAbyvZLaGOZKpmx+jLuxKP+Fik
	mRw0jRF3ILHntuHFhThpT/us0bEQ7io9QkV/EsLinwDxzvGoUugV171Jc6SZ033dgySGUrelo/s
	bggma+sAfisu3tfz4VCRYU3kmj3iBE2bhqxxwqb23wq9mnIAeIvrdtdkSWz+BH+ZUk/ij72j0k0
	pl1HdfhKedjJbvMaV4Uk6pA+yeqAIv3ExVvSsPdGW+XYG9eFeqGu+RcmYpuRNwAzSk8v4MKXrW/
	okJng01w0SU699I/myJWwE2yx4CWJWfXcqqReZeLSbOkQrKhxbfcL9NTNfKLh/ZWLYFhgu8wS5F
	HcuX39hhfcZ8xpG5/eCpT60nEbqHqBJL4nWxAZ4Y7jko=
X-Received: by 2002:a17:90b:2882:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b5e0699432mr3877289a91.46.1796460179643;
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 5/5] ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox
Date: Sat,  5 Dec 2026 16:42:21 +0800
Message-ID: <20261205084221.1564842-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BCM47622 integrates an SPU-M symmetric crypto offload engine and
the iProc PDC DMA mailbox that feeds it, matching the existing
brcm,spum-crypto and brcm,iproc-pdc-mbox bindings.

Add both nodes to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 182ec9bcd3..60e1f556a1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,21 @@ psci {
 		method = "smc";
 	};
 
+	pdc: mailbox@8001c000 {
+		compatible = "brcm,iproc-pdc-mbox";
+		reg = <0x8001c000 0x448>;
+		interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+		brcm,rx-status-len = <4>;
+		brcm,use-bcm-hdr;
+	};
+
+	crypto@8001d000 {
+		compatible = "brcm,spum-crypto";
+		reg = <0x8001d000 0x64>;
+		mboxes = <&pdc 0>;
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

