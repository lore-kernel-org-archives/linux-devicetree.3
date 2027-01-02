Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911628;
	b=ZJlw3eyno5B8/bL/eNcGN179dh6DRa7fQ6hsD8ZbzKF2DnlNEwJaQ/FSsDgJMxRq7Gq4
	 AQSmx9W3JaJIlvFpkDxYekYLy2038fe/6UMDhMO1CFoGzn3Y7AXwTlRm+thNF24mmIJum
	 x616vZ2Dqe1I2OlWsPLcDegA9kjF5BkunSRmwP4UYow+AczQ0KzrNUQr3yl3H183S29T5
	 bY8yCzuvVwosHchi3HY4hy60fL8GVDaKUZ+2Bxx6Oz12HQCBiGgCE6wC2no17CAiwa0GO
	 5BRjL/s/tP5qqNaRSjqcN+W02VbU7N9DvnkFMzZIoFs+g/7jnC2yMbpfvQ7XvbdE8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zQmZUeCXVRhFtfOOvlMNu+IU3ErxENd+exZOczRAgrU=;
	b=Un+u+WftAYwzHd5MQ+UkIPYVRqXtTlgszM/fwlpEQUOpawpeXrwGozUV8AOCFy57Rs+e
	 tID5ll4v+aFw5+TGQjpUl6v9ud/Suw3FGY1b35aDIgOqS4Hjdfv6EaT/hFwT1azE+cmcS
	 SUcb/ik4JuXozl2JwfQfGcOnAt4YoJ/69WqsG9VUf/Uuh1rgvuus1WPKBqZmvlZbrGrkB
	 pvxkaD7HKAw2cyKo/uNjJxfrd8TileWt8x5KJevQaO8w562hMJlxMzQKHuz4NO55AvN9T
	 /S8MUSSWLVKj9jEO2V35A9vRRhWVdwDPg9EArWed7wM9UM3jjxxF0OI1yIlX+ifzQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=fail reason="signature verification failed" header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=gaUJAqPl;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF299606A31F;
	Sat,  2 Jan 2027 17:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF299606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=gaUJAqPl
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 0939ca5cd96f31ca05e534de;
	Sat, 02 Jan 2027 18:40:05 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798911605; bh=JFogCY6ISesno/zH6wpPgAloJ6PcB39+faKttlQy4Xw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=gaUJAqPlhpKxd+2rQBHhCTVzyj2ah0pMQgVL9n1aZ6XgePnKswhP7b7yrwdf7j5zU
	 lxcg/DVQtQYk8gyVJkWQBWwd30DuyCfPpf9PbVda36/i1pztdD7LlAsY5zXIEx7y3Z
	 wLkxrJLI+tMThR/zDebLUcCWKGHKynbpkRh4SR09r0CXkYvhdR9Ckz8dy7T5d8QaQB
	 zlEma7g+fLw86RSbW6FxZ6EIgfZyR2dXVvQE7x++uVbH5f/+W2xk1GYl8EJrYTi7Lf
	 1a9WcrpL2ilgR9BMDkqA0ZEcb9kW5BMWQU92G5kZ1YpciqR1dnVtn8Z8HFeBrVohuz
	 dfMJ27ANcCh0g==
Received: from [127.0.1.1] (nat-118b.starnet.cz [109.164.49.118])
	by smtpd-relay-5dfd47847-5hm4h (szn-email-smtpd/2.1.9) with ESMTPSA
	id db49c610-caf5-430b-9b64-9fe6d924a0ad;
	Sat, 02 Jan 2027 18:39:58 +0100
From: =?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Erikas Bitovtas <erikas99876@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Miroslav=20Mr=C3=A1z?= <mraz.miro@seznam.cz>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add extra memory regions
Date: Sat,  2 Jan 2027 18:39:57 +0100
Message-ID: <20270102173957.3891445-1-mraz.miro@seznam.cz>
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

From: Erikas Bitovtas <erikas99876@gmail.com>

The kernel attempts to write into one of these regions, which causes the
hypervisor to crash, resulting in an RCU stall. Add extra memory regions
from the vendor kernel to avoid crashes.

Fixes: e3738a846e67 ("arm64: dts: qcom: sm7125-samsung: add initial device tree")
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
[Miroslav: dropped a question from the message, added Fixes]
Signed-off-by: Miroslav Mráz <mraz.miro@seznam.cz>
---
v2: Take Erikas's patch instead of mine, as suggested. It also covers the A72.

Tested on a Galaxy A52 with the base commit below plus other patches for
this phone. Running code from 4 GB of the remaining memory no longer
hangs. Without a reservation it hung at 0xb0400000 in 3 of 3 runs (older
kernel).

The tests were run with the help of Claude Opus 5.6.

v1: https://lore.kernel.org/r/20261231014816.267301-1-mraz.miro@seznam.cz/

 .../boot/dts/qcom/sm7125-samsung-common.dtsi  | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947..14615d0f5 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -158,11 +158,41 @@ cont_splash_mem: memory@9c000000 {
 			no-map;
 		};
 
+		dfps_data_region@9d700000 {
+			reg = <0x0 0x9d700000 0x0 0x100000>;
+			no-map;
+		};
+
 		qseecom_region: memory@9e000000 {
 			reg = <0x0 0x9e000000 0x0 0x2000000>;
 			no-map;
 		};
 
+		kaslr_region@a0001000 {
+			reg = <0x0 0xa0001000 0x0 0x1000>;
+			no-map;
+		};
+
+		hdm_region@a1000000 {
+			reg = <0x0 0xa1000000 0x0 0x1000>;
+			no-map;
+		};
+
+		rkp_region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x200000>;
+			no-map;
+		};
+
+		uh_heap_region@b0400000 {
+			reg = <0x0 0xb0400000 0x0 0x1800000>;
+			no-map;
+		};
+
+		ss_plog@b4400000 {
+			reg = <0x0 0xb4400000 0x0 0x200000>;
+			no-map;
+		};
+
 		pstore_mem: ramoops@b4600000 {
 			compatible = "ramoops";
 			reg = <0x0 0xb4600000 0x0 0x100000>;
@@ -172,6 +202,21 @@ pstore_mem: ramoops@b4600000 {
 			pmsg-size = <0x40000>;
 		};
 
+		sec_debug_region@b4700000 {
+			reg = <0x0 0xb4700000 0x0 0x800000>;
+			no-map;
+		};
+
+		sec_debug_autocomment@b4f00000 {
+			reg = <0x0 0xb4f00000 0x0 0x1000>;
+			no-map;
+		};
+
+		modem_shared_mem_region@b5000000 {
+			reg = <0x0 0xb5000000 0x0 0x6000000>;
+			no-map;
+		};
+
 		rmtfs_mem: memory {
 			compatible = "qcom,rmtfs-mem";
 			qcom,use-guard-pages;

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0


