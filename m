Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394233;
	b=eX4tz1OouAMgDD5EnmL6+HItCN9P+oLp2cljkuRxAKR94gl767g6mDEXm2hNPYrwfCMz
	 I+iXLtYLMOv7BkhTS5VJQ7JGPeFZNra3edWCkhGIZdv65il6U2bDulIJYUYsa77VC3DVn
	 WGD3LDRRJyDjDuxQ+kAEswD+cAnqegFtYfHljeUr+MuInhuGCem0DUckWfbOSJz7gRMsZ
	 qV/dls5ZVRSjo4DB6q6Ms25OslMI0SuIPBFQiW2tZufhGa5GfCuQrPbE3yJx7OP6XAsLw
	 xPOO+a/1c8NduOZXHjAum5DPQhjn8gjdsWC9Z+F0QktGlP6UFvBj3/QDU+S9nOtss/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
	b=Ev8XrpOX6SrWp2sknX3dtiCx7VEWwg1apD15okrZ32WGPjla4e+PDDnRkdUrE9KtamGT
	 0Z2AE0Ea9XtqDjDpV7dtysmi/6krrDUJT+9sRgk9sDhV+beGlbC7sCg6rQttrMJfM2gjS
	 FwhTUa4pNSPJPJG80gr/7KhMIHAxnlUnXJU2hfktxzUgIdNBlvW2GkO9T59Al/rzm+ICu
	 HOaQszaaR6Vo7S7s31x+vqw82IKTkMb9Ug4Lui/1Oxjig9s/dLTMpm0k9nHvGy6jEki/R
	 caG3c07sz8npGYI5caala6XgQd+FTeExy+D54QyDIOgpchnTIFsctMki1MYgDQzxv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61760606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61760606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso689427a12.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394233; x=1796999033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=HuJFO3qUP+Nu8rwzospMJlmeyLq4jlJDGTzJX41oe84uoF/3JoMBiif7YwqvgWu6f9
         rGzGWxwju2Nixi3RR8q+xYS0Lc0FPHpeQEzEzAjoCjAkPJtRq4LI8mJvhsTZ5at6xLsw
         oqBpdhA0vrAr/FMVmaDiVXFiuLYlbBpNsivt6XzEYlbWlN0CVSgClvmkDG8P7Vcbd6Cd
         ZPX0TMYTy6evy3ltV4C4Gbcc1Hrmt48p2mpE3PDQaHmerngnDzUfNMFdaKnUHefMjqPj
         JaS9tz8nP1Suhv2urbEY+DgS1BSilurAGjVPSSUqaT1GIoYxlo19W93asCNrGirwQTQP
         Yr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=F8I7fge+Xw1Y/wSr+Wz75z3Q3bojH2qPzz3jZj2O1hiP+7/L+fiqxT6du5/AqYEiz/
         OeM1eluhw9jL/4BD1Q5cFOJ8guKNt0cC+cRpqsBAwxOduCUtUmeVeisRNpxSGiulQDMA
         eboPXDgdfTYlYoy5n4QV6fCjj4thfepVM1hE6q9dDKA8/QxxX5At8Q9VRhYHZEEJtAMS
         Lxa4SKJIJOrMsJjdSCoF0sv3UC431JUe0a+JJWW4lyoCOy6v59a50Ui1VfWe6oAqJRP0
         IYr49rAuaQ3ll3c9ep1zEF0c11EQZjv+inohvCdQ3F9H6Fo/+UvGWOSuqWjZOI8oK4LL
         MstA==
X-Forwarded-Encrypted: i=1; AL+hErEYrXNAtXecL6FmmkL0d8v4r+1hXmCWt7j0MoUj3+2s4ggCqoxgdeDJytHF7TEOS0hX/N7iUDMmOFtM@vger.kernel.org
X-Gm-Message-State: AB4q+uElkjlLAnLDD03lGJ6+uhX5Pp+IdfieROE5i8xffMLpC1ml0bRG
	1UAb47yPG80GbKIU3bPwBvsfQOubbrmq82yMqgzm8Q3GehJC3boQMR4+
X-Gm-Gg: AZFdTZeYfuOV7Uy80EM75o9rj35kl0kvAsTrHcA5dWsGD1Kh0wNjX8T9N1oJjYZ9Y+M
	Dthytj0S/CV/v8ljg7pEosB1HAULgGCHUKMUqIXiV4m91AGvlsySohv2ZBXYmp8/RV3dKDjbW4h
	tslgoPpd5L50XzCK3SBnD8ngEsVdQzvUzso+dEbCV12TffIF+Ptt8YK3RyLyN3c7Q+Pru8mKhXe
	RfYhEZoCdePZtWcCZDV18g/sia+RiV/U4c9GmCvmrHWppx5yfcSOte7tlaaaxn1VloQKHlWHTpd
	8dUl4GJHxHOf3Qy1rthq7bKfiI4I8lcRxvAWPS8QCauAGwxre0EMxDUCGejfcec3q2QEnsY6sOc
	YlygtwIPYJDQGCMynxNpPEwDz/3B0DgLajgrZ+FGmqOEtB6fgVkUziuioP935iMlZQPZlp3aTZG
	B3xb4Jv8Jspq0j1AF5sSIGFv2imb/TcfRoGNS8ZlHun9MyBCxzV9OflEiXxCULjPh9/PdjLHAgY
	wwSxtCI+xPKf4AQ1g4TBoMZCfJd65rV/woHIlBq5/VJgqRg7o3HnUesYUq3IjnRFeBZz5/EYj5Z
	mZwwt5ebA4zq+2miWoUuY9NIgXstVs0=
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b5e06075cbmr1830116a91.34.1796394232589;
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Fri,  4 Dec 2026 22:23:12 +0800
Message-ID: <20261204142313.137015-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..a40a278acc09 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,20 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupt-parent = <&saplic>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0

