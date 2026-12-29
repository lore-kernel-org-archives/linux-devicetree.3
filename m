Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549522;
	b=hTUmBi4I3moT5/++Crpj8eQhm1uhzjzDMnB/O2f2jyu2SFEaq4NrU1NYZfiQMXM+wtKp
	 +45++Lt6ojL6EafFAgrx5ujlVR8nU9iJBtuT5yj4MF5oOqkppRoFDwIPITKdlF7btkQmN
	 6SLeRcIVWXH3VmU4I1A4WbPKcJc2tCqnVbd/+J5TseRUNuvd9UrtIy1xBAB2zqq5Fk8lh
	 DOeIcsQczXf/kyw6HBkGENXRj3Np5NL9k62THz66ZbBTsYl1nnHF2y+i0ybJ/+keVlUNO
	 XnHPP1ahYf05b9J0Fn15bPkF0dMFJjlIL9oCDRM6zKyEyI0bwJudFEQuWNqXylkfOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
	b=NGRl1AChj1xbLU+NnE3vtvs2bWY4tL0aySSP3WKZNQFqA5SX+JPTvmlztFyjXfaSwyDA
	 WeU6mFD/n/MbuO/Ph7zSw9lwcqTnXJiYY3VdepSx8RBnHKZO4ln31qhtpDDcO0cHEgbce
	 v2lFJdtweO4LH0Vfx01hgFLZVuyPNF4216NclKrfyd2O0KefZS3nL+3N9qqKLrvyIPV5p
	 28qbgSzwSzw9QqAKKP+XkKOBlXqqo8bV8p46HEYn/DIKa0Js8xkYbp5tbepB4tH4jW1fa
	 x4DS50pTYlcFyA3to5W5c5iAawLJWBtzyDB7cPvl5dMY9gFk1EuFAhAvRBWHAheD8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJNKtk7N;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D3C606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJNKtk7N
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3323392a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549521; x=1799154321; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=OJNKtk7NKji2Nc5cLADp/z13bhGugCtdU3AxlpO7AMzyUyXxj9rb86FK5frrgxuNc0
         S81dZ1P323NkIlhMqmIMPBYV48Fpqa1g7wzG0U/U0C5NLpAE3ZGC5sxNAibGimgc88V7
         KR+gsEYc5XilWvMawFz7jIEpTQBqnag/P5tKbNZhTGKXjT18e0Jlx8dG6BSgAvo27FFm
         5sbd/W7kSIIA8gzrvS9t9vic8dM/UodeYltVEOfgrAKRzqgFkNwCu7DZRjXMQfXQumao
         A5h+RgOc6gyI9N0rgk1bqlCQk6gUDp3eV/oC9ZSbX9rzrOfyv4VUDmIOnDK5AP1ibGJF
         9sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549521; x=1799154321;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=051mqWWcqh0nZpjll67ihsty0etJxjH4N/3hjIMBLHUMtivxqT6/MfbNiGg5YD6gzv
         /XsF7GyVMOBmVBx3D1riyCcSQ48gitwkoPGawVOeInJa+vUL7B797ESax2csgi4e6aq6
         YWZRp3HWwk1jTT8jZxyXiWJilDaWnvvM5C5J2ybDlGHa+b4RUswBufGaFUSor0YLMvzM
         lv9R6fKoAWxZh621X8A1ta0JUM8Y8WsOzXrpy2BhXCZaMQ5MxHgfdeSyEdJDIo8gmRAb
         VNMJtOMgOvkj1K92BkiOMvAaBuXFhehoE44z6snP0PiuXIK0uT370iSwXmpdMF24OU4a
         WIgw==
X-Gm-Message-State: AB4q+uFbpc3Dv0mjYnWXk6GOQP+46A4xhBTUEdt3QvtniuLqtYtuqL4k
	2Ihm3h9GnCo/Lv7aZq5TujrcAV0gH2ijLfKXk/R60GazYe1uY9owdbcX
X-Gm-Gg: AZFdTZfqA2bGnSd4iAyUGhjcm1gZOFFjSpOTl9YUJo4pqHhzLesZg+oA2+MCvlAEwi3
	0E+LaiTgdeA2GwySq5WTjiO3pTnkB0Er3pYy/zo9jpXlRrR3mA3fjXeiYS5M/k8qwiZbTfGQCqS
	CuqgvqXg4CP4BenOYFkv5Qa4ZZ+FKjl7bUrT5SmCTceiAMU7WFsZpqWD1ZhD24MLR686W8wBuoR
	8l97Al0Vu5lxqD0Ik+fefVMDqZWXtyMIE4YHMlMiMLhGf3Ywhay4DQ1tuQYoe4TFeearuX9bAd4
	LavS7J8ai0qIVmLIU2KnbNsTv81rCXzZWgc8YwVl868OHrQi0zjku/NkPLk7tKVl3XWvLzki3KD
	kC1k4W9sQNKjwQzsoP9sER9Zr4GYFlgydC0WqiNdCTwpSpB2oxGokLc9RTVvi+OmIyYngFw//X3
	/GtQEklt7bpC2qVPrUS/hebpsJoCVShbWSuGb9f3RxVAM0tEDCw2i2F5Tydu60Jp4at6oDTdRFP
	aX2AMy3b5Eq6caaU2416HGoeKhPBGZQ4Rm3YUCrHK0ot4fChw1DzfFFIyJ1rzVs+ny6vwIMo+6R
	mNsfriUGFe+r88AA1Qw/994CIRtXg9dEUJrSCPvtFfXhw6azn1n2b+lzR7MlbCuqWDPEuh7QdJX
	n9LrT//eAr7fTIqZk
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr19712261a91.42.1798549521066;
        Tue, 29 Dec 2026 05:05:21 -0800 (PST)
Received: from [10.10.15.228] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm48613123a91.5.2026.12.29.05.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:05:20 -0800 (PST)
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Tue, 29 Dec 2026 21:02:48 +0800
Subject: [PATCH] ARM: dts: aspeed: sanmiguel: Enable MCTP over I2C on i2c12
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
Message-Id: <20261229-sanmiguel-add-i2c12-mctp-controller-v1-1-453d8e9daf59@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHevM2sC/yXNQQ7CIBBA0as0s3YSmUS0XsW4QBjqGAoN0KZJ0
 7sXdfk2/29QOAsXuHcbZF6kSIoN6tSBfZs4MIprBjqTVkQ9FhNHGWYOaJxDIasIR1sntCnWnEL
 gjBd9vbHvtTKeoJWmzF7W3+Xx/LvMrw/b+k3Dvh9JpMWZhwAAAA==
X-Change-ID: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Potin Lai <potin.lai@quantatw.com>, 
 Potin Lai <potin.lai.pt@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549517; l=1093;
 i=potin.lai.pt@gmail.com; s=20260522; h=from:subject:message-id;
 bh=SuYJL3DJrOfWjadnMv/6+KczNEhP2B/DvXYBp77VnaA=;
 b=RVMN7zYpELdcr12vrrcTmwhwBacZCyWLmVcFjUPngNFKhuc4eyx89LYiZmbM+qY3C5Qgw5hqn
 5/9G/TK+fc1ApQWeVuXqth/RCs8jktJf0dMP32oXf2KXvd/HkxHRY6B
X-Developer-Key: i=potin.lai.pt@gmail.com; a=ed25519;
 pk=j3/nMxzz1ZPpp1revghyZ8IqOnwi6RWfuxXN2XrNMRE=

Enable MCTP over I2C on i2c12 in multi-master mode with the BMC's
MCTP controller at address 0x10 to support PLDM and SPDM communication
with the External Root of Trust (ERoT) device.

Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
index 3cc6e772cc8c..54b00e5c4e4a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
@@ -537,6 +537,13 @@ sw_config: eeprom@50 {
 
 &i2c12 {
 	status = "okay";
+	mctp-controller;
+	multi-master;
+
+	mctp@10 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x10 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
 };
 
 &i2c13 {

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2

Best regards,
--  
Potin Lai <potin.lai.pt@gmail.com>

