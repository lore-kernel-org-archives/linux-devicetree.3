Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346795;
	b=DYOQxNSsdUTnW4qINV7LUuYzZHvAavfJ0vLCWBB2phvv4N/psijDp/e1kvqFVJqlK48S
	 HE8CmvUehoK+NTMQOz8T0d3nsWJ6GHfmb9PEupwth5Fh3IbFJTEUuMsW/4KREHnnJDlti
	 gdeDznfznKNhRwmqawYOzzFiOHo0rX/LnmDU7P2QiUC7xd/eM6MzJIE3m5Np5nNKePmjb
	 aM08bO1S+HhNFYo+gYxbvMoKLDz2WqIhbRaNBFyNMUiDIo+16xC2GaC/BxaQRdok4rQu4
	 6T2VO+f0oPeD0DHLSCmbD/cBGn2tfbYkRRaFGhjrciBI/QkKb+n7dOTlqMSTfdX1YRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
	b=Aw0PsRjxzwGl4Bzg+bYaApxDrGsIqKjLV1FzYVgCHKOKtHX7FIXza3yyiIEMxcXOgxiL
	 0zXXXgLj3K10hHdeREdYEVE2QBfNCh3JrlcTeV2B+mkEIf7YsyY40VnSDPmUP/JsMqeUs
	 CNpWrAvSaheSWdcYllspa6tc7lF+mcMGE4ez0OBbIoO2p/CmMnW2TRmiz4W2VjI27+1FF
	 ljKoCDEoWptOX4JxBXnsK1FgWvRbfUHyctH6/jDGxBdz/SYmmDYtp/nCye69MbMhLljjZ
	 U/4/YE4v/s6JZJ4dIDbdsJip3j3s8ekzB7jurjwu3XCLrkuF6o+DJx6nMBtKKOw6pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A5F606A68F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A5F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1903516f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346793; x=1798951593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=hdPdJOr0ah/vTyNFUHSxPpC/kfNVVsWXeuumpcJJAF7CdqWr5adMqSW+gjjMBjzrXl
         3moJB+pW4s4gel4lxwG76nlOJUuNMLb4ZF1vYBrVD4enSGOYtWddGgpuqI64bFAcn/C2
         ++v4liPfa3a8/j/2T94pBvWb/NNimRBD5LTMGX2FQgOt4SKLy+evMtlxeFXq+AriuVbr
         pvmGo0EinMdwzPaXYisjuwPpYxa7u0tVMInl7K19B7oyJAoScS3MZao9qvEKs4RMtA97
         duSrsx/EVX+mc4iftTit2Sqdt8N/mnTIgWD96sGZ4wcZKQ0CwibnVo6uJqHT15DwyTGU
         HaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346793; x=1798951593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=vJEkpvJ6L6nhVgjLieQiwuxbc5Ao4PtFsIGfQJhY8aF5MsU8KB7rTY6y9q+N7aDiqA
         L54Qpc9t3NZbKT0/+gDtGUNW/x4JldlulC5RIME73GWS6WumL+zGkTgT4GjupoZqygo3
         eR94ehAqIcrfX1WJiT04pxKZ3Q5ybCAMGgOj/hhoIVLvV+Af5Sc0q+GnWUs1ettHPD25
         ArQq0bLdqxSC6f5x2AWY30cKY3qy9idOzAOfWOQgv9E+dxGm/KY8ib9YgkIhi6AevntS
         sAaPI3w4ICPcJuGlEWQuhv/7G/dZzyllFPbxGBLMEN9zBSswcCNBe8oVP0fb4Xs1ePe1
         hogQ==
X-Gm-Message-State: AB4q+uEkTxL1D8FcvN8ich5ZNp05vJcg74pkvZisxKwhf/RK1Qi95OlA
	aUOmbUk+5vfRM9yYdYEg3jxJYlFur/0oqBg1XovLIhlCXpAxX8j+eH3b
X-Gm-Gg: AZFdTZfJVxY7KYizV+VaFpqdCXYtFtghDkSPj0s+ZJHWdz4AAdXJlZG4MbhYDqjGifn
	antt62ID3uE4/+f+bdJ09E4E0C4olwSzUT/IhJBS4EIDi0AE+DIDzHN3jBu1p9yYYH3R7s7P1xZ
	MO0ErHSVLam2DjIspXt14JdPLY6sH/jQdaJlpiujCtZbev8HDsb1/ouzyVwwvN6gLYtpKtVVsKq
	GXYJlsEprSHYi4q/N8KFu0ZO3uWjmZU+IVGneiX5gGpAUQWvmLfxkv+C4qiElX2/MaIoV03aRLx
	gzjjtbcW6zgrjtAvx+nuRNmGJOPDoVUOrN8X3DIjaawN/yy7/7YZu5N/ATX0O0k+hCgSxBaoX9y
	TSYobYRK3dtPWygn46FcH0n1QfoLia51eJ0eB8iYyrfmZ5L/75dQezDCqNqnTg6mYJBNUW+s5e2
	1VdhdZbBytIJXiqPEwHAlNnWOI+dDBJUF4NJ39kD7B6X5yxnid6moPe4XNNV8S/cF780o+t8WRW
	lq04nLX62zxpDqgbd959MODBqE4coLjcABRsYDe/BOKD0Cga7GeSTbv07YN+t1NWNHP6pArLDFL
	1iyQ3Qy2gM2dMmwWbIWR0VN3040kOHLJ9m9TFaoocVpBcVKuqZAp1dbw+FP2mpMghdPQNAhEyyg
	KMfDXNyvyoCHXqH7Tz6VqYX+UROrzeBQjU/SCpASYr2qfHQFf6HWTVR5kX8QqeDiVOA==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id ffacd0b85a97d-4effe7bd73cmr24925927f8f.28.1798346792698;
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 05:46:22 +0100
Message-Id: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Move usb-role-switch to the SM8250 SoC devicetree, matching newer
Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
boards using the default OTG dr_mode with a Type-C connector do not
need to duplicate it.

All existing SM8250 boards either override dr_mode to a fixed role
("host" or "peripheral") or already specify usb-role-switch, and
dwc3 only uses usb-role-switch when dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
 1 file changed, 1 insertion(+)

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

