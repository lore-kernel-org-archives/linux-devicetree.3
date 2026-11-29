Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975338;
	b=dRdBhUlKo4cNXE992B/fz0aHE0pzMsE36/+xFLjfaM2tQhM8FMA+r216V8l7RWFliet1
	 yPcqFe84GFu5oJjLN4qZsqMpAJaEqQbZpkN7FsLbXxXNVD4WbFMEVWTDApEP/iy46wbvJ
	 McGIYvDIqfpvWvGq3y15rsUmZ0gOoNzz1suwGyd9QeSgt6l0JNXGxnXK2S7d0+7NbBNVd
	 Sk+cTW/LhvWBKDDMWpbWymwd7UGufXqi4eUNFLYCwOqTQdAwo/SKjfWARnFr/BTbp95h3
	 3CZB/9QF1o1A2LE0GB2lkDX9wg5GFjlswhJlNNIvr8voD+eawGfTtA3mK8okHTuL2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
	b=LvGPe0iLvnVvYFZHtiL4bgP9PDrRPLQ99xz8ZI8WBTOt/5bx2anxnaw8E6ODcN9gAwLO
	 ziqn6OOJiwNa6yhJd+PW/9WeMXg/1RLeT8OtVW5pD+iMdgtQiIOnX4Rtl8ghJ4jpLRgPQ
	 Ol6bvqJRdfBTcUXfQGTp5KLZ/pRwtU3B1gf5e44ueSOaMoOfwDZnQbq0T05oqd/V+IKod
	 AbgPV0lSx/AvZ6GHrIOw2jukJwObKh2uo0PpODZXxQukNjkNT2C4jvQo6szRR3/C0ism+
	 UryKRjeG/eL8lzkko7JrHaUWKPc2hTTf4MJxrNXGwkjjL0/8GI3w3WDzep1Ow+BY7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D6uJR6J0;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4CC606A33A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4CC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D6uJR6J0
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E95D93F20E
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1795975328;
	bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc;
	b=D6uJR6J0bv6nbecvzUSjs+AOHOnLd7plVtPHCPyEumvtBkMxw6ZfV/vU9hSasB7jE
	 DWSVb28QCkvRm3Y5/IeG01vhvUFqt57T6upzlDiWzYiX4dhya3MRI7tmVTsN7cRg4K
	 vsSPeeJrBTI3MOAmvD3RtxNFgO7v8I7K4tDHZDyYeyBqdyCUmjEFWcUXMC5JdMfn2A
	 ITgwcplqCXb/m/F+KvHGzoB/Ns9c76bY6yz8hTeqbizQFFnvsiJY8TxIFsntVLwhNb
	 cy+ZskzoRWoqbs7KAJIyr9Sl1K18dfi34U7lqghbUZRNT5ZGtaS7ToNe9VUkv0sR9m
	 NTHTebYOqwP4Ov+joI4eO1vFSq4GIP69Z73oWUrAilSvQ45/UIltnqEKEywWZn/37n
	 Nmm/+FfQU4om4v/+LHBPvjUzCivjpGTgIN+Sl2kjif7hLClj6GFjForjzxTITS1CkC
	 +e+8CbMmkE9wK8f5M68eYMVqxsld4bQZ1dd5KgDbaKbkEUDMUgqDNJI7s8BN9amv9X
	 K08/kjDGUUbWGS+kCXNcnemMPHI+GK84oAikpc6HKdYf320rNIARsK5DAAEd1UxmK7
	 lyaNtI7elJnm32bKGdKgcnqS1FL6wlZrbfQV0jOlKyTNcIcUBD2KZ/R6omDi1Bvj9e
	 VG822uP7FuHZcM4Kb65ix+jM=
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0af48c18so5846011f8f.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:02:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975328; x=1796580128;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4t/HF1295YMsUgvj2lBBt/TZqZQPtxpWJFYb9vnMB+A=;
        b=ouDFYAXMAzd/3TKH/nBpLp/cQFO9zuiqWdyqAw42LLwnfm4ela6s+h85zg0j0nGp4o
         jfyorw8UmXBuY9e3TXTJSuhvTwfeWWvYUGowGKMJh+PPnZkG5KSHhZVfnyUCJp+dcfNu
         Wuq9ILB89xl05b9BGdIshNbZ+fsrLOU6MQDppcmL9PqQ4T0I3+zYU8Ziw7gf2oG+v4B6
         uDI+pqW9SevOWgDzhPPoMiSvXvhTJsTStqbATk3jZS2FCONZ4dYJHCBIjwzdP1RihT00
         Jq6AEmjx4UVKw4J9IStVSgeq77EqIiiTAn9+a9bs4oyuwYsEWP8oKE58M60NfuKdITGH
         XgPg==
X-Forwarded-Encrypted: i=1; AL+hErEFYSMf0JjPtzSETFJQCcmCnZ+u9IE9+AQHR0orvod/78QizA0q0tiCb8JON5RYAKCSrSbfl3H4fzwg@vger.kernel.org
X-Gm-Message-State: APuU4Z/34kUZukW2N2jcfW8+wsCecvRFKAxJFyiFq7vsE/U5XnKDKl5r
	ol9BARqUX9UsKIiNa+DUWgZJfj3yk31p3nRfF33dlS9RMxbHhi1pBtdu7Vw29N6Z7df1NvqCLEa
	xVdkIdzMQcGCE52w/SjyyHtctyNwsgNxyN+7To8AYbqh4UpR5vDpcZx15prfmyYEQTOis7nCrsU
	HxQ+4=
X-Gm-Gg: AZFdTZfqJ+tXiBd+YaxCjjtgfGlQJXVTyLkvNEaUB8U1ix786JCkttB5rgMxTH00uud
	dRREninURs0kEqWdIOu2AXfDdqZYfMFmVxJy81j5Mpmx/Es1X4Th96v75F8jWHdsJNi7BH1jolZ
	zI/+OdvYGt39WN9bQmE0ymIvn8pGLsX4dylx5IWbEuDQ1fEpiwbO7dy0mTcL3XgN4BcseFUhAwk
	9WLsYzHqciJpmMWWQ7PxTFiH3CpEsHRSs08uYMULzO6BtIWsrJtUs3enS28gc1qPTASisULtJ1V
	c+V7Zu/oI8kT6obKyOu4UDUxsa/2saUj2vlNJUZLx49ZcvMWVf2psvqrsG3rszgSCnhutSRfEIw
	3raJxgJnp7vAjk4J2tvpzpGx77tIVFJcQ+IEAJill8hJ2FOPy75MNSdU5zg9ykb7iyxME2o8yGF
	kBSzQHh91rkrvLYXjbjyEjKnKYXzc=
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr607578665e9.19.1795975328364;
        Sun, 29 Nov 2026 10:02:08 -0800 (PST)
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr607578135e9.19.1795975328042;
        Sun, 29 Nov 2026 10:02:08 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-76-124.dynamic.mnet-online.de. [93.104.76.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm969436675e9.3.2026.11.29.10.02.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:02:07 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Sun, 29 Nov 2026 19:02:02 +0100
Subject: [PATCH] arm64: dts: qcom: x1-denali: Rename firmware to
 adsp/cdsp_dtbs.elf
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-denali-firmware-name-v1-1-c4bd6d6ad7ac@canonical.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs2YSW40Ir0Jc1PavDoFCpt4Sw
 rtbdfktzlkpQwWZumolxVOyzKnA1BX5m0tXsIRisjt7NMa2HJDcKBxFp5dTcHIT+GCi3zcnG5o
 YqKSLIsr7t+3Pf+fHZYC/f1+0bR+yxsXkeAAAAA==
X-Change-ID: 20261129-denali-firmware-name-41fc3782d7fd
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_de_Bretagne?= <jerome.debretagne@gmail.com>, 
 Dale Whinham <daleyo@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1502;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=53fs5HeMmRzl61TzXRH6HiY1TE7/PK8aAFxSIE3xn3k=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDGiea6HSh4UBo43BGo3MP6mzQ10ao8bgQWMXR
 BEhlFG8hCKJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCawxongAKCRATSY8DLM/p
 2iriD/40qHjYKsCi4lqDNd3H7hSxO3hvtHmcMa1k7Q0zC7zlPq7w2TNj/VYcvzTSmQ0k7ZuHe9L
 9qUBn8b8tgBfsAVubSQPSSClCFzFisI7HfMGh6KyDkxCc3Y4Y30XMbmKqR7psNl5a5TYBPDY7xi
 0vDyzu8JRPV29fNQTv5i5xIVE4ibFUek8DQ+9TErlqZqPe+jreq41ZZ+NECFyb4UWoiJC3CpxBj
 tDhVXrjsRZkACVMeP7p184QZjicxrqXn2EhGzKmHZVA7gZnPUI6DlDljkNuPGphJDPDT3TOimid
 q2hOs7O/W/p/96ySLisUzXNI6Drkz3/O3ovguk0Z7F2StkTGYaCI/iZORM5t2YWwCUxul8wyoZj
 x0Fzjkb9pUr72KJWum8Gv0GaPSBUoqS78No5zBm7lewz86PZ6JF1eOJ9zwNIrPANjxP6SUC0WT2
 3NNkffvXljF0UcrzOigelWpBUSZOU+dzHaLJ9uKf1gTgtHkF743JXAqp0xBcJWuooqZeFPPTy5r
 FiPxonSI1fSoadjZ1QQ5z7MM7OpY/mU330m66b2bWW3fnN6e8SNO/2FAH4jOVzXsMhbEevHvEuE
 037A/NCNwZvvXifi2fjHpniDbdjUtSTTNDux+tghmzL5mYIrrqUS7/gA+32arxQK9QAMXwTdnXU
 lK5M9HEHvpp6dfw==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Microsoft Denali currently uses a different remoteproc firmware name than
all the other Snapdragon X based WoA laptops. Change it to match the
Windows firmware name as we do for other devices in the tree, see commit
983833061d95 ("arm64: dts: qcom: x1e80100-romulus: Update firmware nodes")

Fixes: 0d72ccaa1e84 ("arm64: dts: qcom: Add support for X1-based Surface Pro 11")
Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
index c15e9fbec197f..cc7cbd46c0d7e 100644
--- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
@@ -1107,14 +1107,14 @@ &qupv3_2 {
 
 &remoteproc_adsp {
 	firmware-name = "qcom/x1e80100/microsoft/Denali/qcadsp8380.mbn",
-			"qcom/x1e80100/microsoft/Denali/adsp_dtb.mbn";
+			"qcom/x1e80100/microsoft/Denali/adsp_dtbs.elf";
 
 	status = "okay";
 };
 
 &remoteproc_cdsp {
 	firmware-name = "qcom/x1e80100/microsoft/Denali/qccdsp8380.mbn",
-			"qcom/x1e80100/microsoft/Denali/cdsp_dtb.mbn";
+			"qcom/x1e80100/microsoft/Denali/cdsp_dtbs.elf";
 
 	status = "okay";
 };

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-denali-firmware-name-41fc3782d7fd

Best regards,
--  
Tobias Heider <tobias.heider@canonical.com>

