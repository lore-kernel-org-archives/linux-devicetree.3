Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355756;
	b=YGW0rV5Ut+DGxN5dfH9BgR1VxU+RgbShrvHSnzUq+KkEHySN5byc/9Zgn5vy+xiVjLgl
	 38SrrF/znPJrc7Y1VOf54qmuhgTaKTw1Pt/CiW+rPMxSn0sOqKdH0vlYqI67/g7wZdnX0
	 5Tem9KjBX285vWUYp1r5Digr0VzHKAD3teuRn8DJLITS9mblBBe+KT+BY3jusNYszmc1/
	 7sROZD8Ihr6GqW2A+UMcIs0ajAo/gwJrx/ekzXaAeGVa5sOHIAJ/TuRdO9Nv7zgLX45Gv
	 6rImh2L2bgkIPmSJVRYz4ip0rYrQtzMn9NzElqUQ4emHK86Or6kP41LvHHFdlb4wJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
	b=SoVxWwbtptEoeF/jksmx2r5r2R7oZy6iFBj+LD+y0hqiSMl++KqS4mg7Vu8KWLAnyM0X
	 +zDc6/SW1X1S5nzfgYyi/hkkpN4fDLIEktxZWdcaPdxs+Jo0flF1qSQpEsL4IqeYF8mJr
	 WttL4/19I/H5PdyFZz3bBCzUxjvV3wkyrnZsfyTFX4KkMzYASrkSYt43e/jRw8OqBI671
	 Xks4h9/RhWK4ET/QyXUEDtDJtywzDTlT32aHiqQ/es4wjd92oipk/fGIdHGudfjmlBSkn
	 5qPB+zoqMBLcNrWgfkJLkce+Rh6tV5w6Oc+c9D+KTKUZF97v6mBqHgC+3X8q6/C+4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/tyx+Ez";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA41B606A6BD
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA41B606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/tyx+Ez
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so31842905e9.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 23:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355754; x=1798960554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=A/tyx+EzsiCItI+mnMMuoTw/68KYuutt9EwZvoeZdh2qnUc8JmNIX+D2NCZAVAL7LR
         jOHk105fjA93G68X651rfMkmAt+mK2AyCWoXfUxc4jz/Pzmi7Dm+Jp8nULfRA7uwK1dZ
         mCGqQ+2f62Zf2PEyHqlzJbO9w0AwopXYEffM+XfDrvbDdKBmHqjegCqUp7cNecBpWUup
         ZUfYLNJAV8HbyINUfup/1+cwXgzrN5n6zjZkNlKen7m2NjlrJ6t4o18XtyC+w0O8l1Jl
         Dj52D6x+cWqCVzzhPid46rqZLha4Dl5HQrWZ19rw/1mjmS3FqQejKvlhuS7ikcoYv4l9
         85eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355754; x=1798960554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Ls1457LNV584tU9gOiMnaujKXfxEj3McTVRONa2LoA=;
        b=q3lV44dpsqwBpsbzn4RztbB66XjKd2yXLJOW1jN3ZSn6E/oeMyQIjOVvXhBd+BCZHU
         jA+/ecCIurFrYwXI7HLlerywEAirdUaaVv/Z9TFQwMuf6urKKRoSQDpv2KPwc+0X9JtC
         5+fBL0W15WAeCM5ZI/Q1xCDqfCHrqD5fZgumyRxCM6QoTXi9qEpxajw/rDUFcJLL1RW4
         x8/E3pJyjYuA9WRPEQE3co09Sp62VIW5UAyxLY1F0DiQX1bJgM5gMfplCMhyTpjlIhdU
         vfIcjvLfp2tKeL4c7Xqtfz8pnrlO/4IMgvcJQdYiXMR4ptZjde2S2J3VtInZLTrs8oLu
         FGMw==
X-Gm-Message-State: AB4q+uFxUmIsB/K36bRsVhRUXdtohl66d0MWfuOLoZfYQCUSrrHUgoIv
	6hthlU1dMPVLAhXj6L104TKI3KVyw8mM6oDPEHrjEVaG10amwikvtvIF
X-Gm-Gg: AZFdTZdMWBki/rh8hPi4yKwyas5q7SkbUputnG5YKEXKr1UNJFPSKjxjEk+ct9SklTq
	cqhLJUMH/lT7Ai2+srrhzUG4rx0qDOTkbBkLXbsHtjxiCh0XOANdF6b71z2VHu58SA+WUSHaYwg
	Ywhdn7oMOtSFQpXSgHqFBr0xWNSkBjBDyvK8XTrmmd7n1i+blQasx1I7YbX9pB7FkRw8g6VC6Vx
	150i1gynM3JObCCcMHSB4vETJF6rOzKyphcsQX5vGKvl7CWDunvKKO2ps2KDNm3RRrKPAqGZVCQ
	qBu6FhmY+yB52KmccY/hn9PlInflwjUk7FviZ88PUOWpm9CLwd5f8hTWrUFufJO1SjVNU8JfRyp
	pkPScQvt1SeItELP6e0rFvxhLn4Dql93g76bLg3d1Q1SuWezyLW8hWYXZ/RKYoCGKKjdzlr4dKu
	CHwdl0b5YFh/Jdc2HUX4ycSz/mC+OY8Ke2qaFbT0f/BiI7qdmawnkT+XSLA+J/0v1oQlv2vhxET
	em8AQlXLnH9u67QaQZDhisQZQyN+V5AD3JJKFAWIgc5QMPQC83QT0uVxiEnzv/hLzZIy/tKSSCy
	bJno5M7BO0lbCCUP3/yaLDRRn9GddjJM/JMStEVcMB/WVSGJptib0CsLoocR5xHyzd9Lb22yB08
	MVKL0z26vJXI/2OvRtZvl20/cEr4c4DK5q2sKglo6ZDl1
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr245048395e9.17.1798355754266;
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:54 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 6/7] arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 08:15:43 +0100
Message-Id: <20261227071544.11513-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Move usb-role-switch from board files (sm8250-xiaomi-elish-common.dtsi)
to the SM8250 SoC devicetree, matching newer Qualcomm SoC dtsi files
such as sm8450.dtsi and sm8550.dtsi so boards using the default OTG
dr_mode with a Type-C connector do not need to duplicate it.

All other existing SM8250 boards override dr_mode to a fixed role
("host" or "peripheral"), and dwc3 only uses usb-role-switch when
dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..98326f5a1dd6c 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -990,7 +990,6 @@ &usb_1_dwc3 {
 	/* Remove USB3 phy */
 	phys = <&usb_1_hsphy>;
 	phy-names = "usb2-phy";
-	usb-role-switch;
 };
 
 &usb_1_hsphy {
diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

