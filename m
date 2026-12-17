Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500274;
	b=L5B/5xsgJm1ilmCBx18lGY8GqTGEeN8aIYu8vA++GqB0s8AGJcvdDdspUWBEBOk1U64t
	 lyofkGfOuIULyB9Q0wyoJUCFKGSbNrMii7/frV1jwRvgZaOmDjykoA3IAEKCivUN9nuA7
	 NFLff9G9nnLry1c1Vb89R2ZTon4W/M4Bm+IJXZ2sBuILA89R768MlZ4h6vQvYwp65cXhF
	 g+GSjLC+WPiBaWq5oNOaHxdz6X9A0QWkR3WBUdteuT8fxfqBGzWwsbKIKDubGfs3KDv1i
	 BD4fNHQuw4GwrU0pN4/IusNTtIX8T4kKGGeyI8Q2iv7qMh8rmiqdmop+xdhO4DaEl0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
	b=Pmg86mvwAKjzOmwLiOLIEyI1Vwu2g5dPOyDEYSZoknlwGTlhATPNeTjeVAqk05PUNmfk
	 BDYSuirOSamERmwEJ1oxO6jIdOUpPFCBNQy2VO5AhJhdAN3ShHFY9LTDLU9SFGfvnr74S
	 Y4rxhY6K7ytIoLUzK152nvJEWsT3LIPiHHMhmYGZ85o6urIfsWkU1erqI/P5nU8c5Vn/v
	 vqdUzQ2LCEboh6iGmoUWDrQIKYe7BP9V2OLSt+UwtM9qlD7g0DV7pEBEWvWGs63OBs8i6
	 uTSOUeF4qVNthFgqUGKaWKmtR9d76TTfi7CO4TKnGipVaiW/C3VBLNRbSAa/eXj7F2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECB8606A684
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECB8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5784195e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500272; x=1798105072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=jKBna5XqGpXbQgtFYJa6g4lGHVSkHyDsVBsh1DNB+YGGp/g2koB3B1yTtKaSWVSBHP
         Pb7ioEFqCXi2hco3AD+BCYFpb+JiYlYyC6pCQdUjiEw6/v2bHDRKC2xSRFSq580pH4AV
         6oTBaPL8nIb+0TGXOm4NL10aoKFhI0IlxL0YnQicMlIRZfQQOSFnlJCWMtW9F0X7B/4b
         wulalyy5pqYbOLlB2alR1X1yM7k24X1LYGB5ntjFxrBeBisf2IYjMjG+hlxFskkNPgUg
         wllK48fkr+oprPKR6q+cW30EvvvA/t10Zd57eCB5VcCe3yW5Su0v2tptP7aa8vqFmhHz
         3G5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500272; x=1798105072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=n/c2vzXMNbPa3/Hq8Iu+1AQV8ESgMdxMVzL99mifqYlM73QtpovE7FgM55FVIZ+k7m
         oulY/B0HMD1YF+Bh+cywteqrduKz7kCMa0mrELtEjoIM5XgY9VrkKjdrhnQq9185RI3O
         m8+MdZ2UdE4HUyLqEa57Z2z3ENcJhatiz0Y1ACzjzmbds3xYTI6fN89HcZdDrQb8CvPc
         29h1cLBSgnQbqkBuGiKbxRBUgz6w1wKkVIlLsmJDlWeoJBsvO9LgnnZyRyTVDI9qmGqM
         aFFQTpUf1KW/1EotasafryGTjPbQry13ArdClUiSKC7ik5DrKmRlNKP/T++AX9deEdzY
         Rk0Q==
X-Forwarded-Encrypted: i=1; AL+hErH7CpvDc+Df4f0oG14gPgflYU4XxJwNterr6n01d7wpaXsqx/eB1FC+RuawDu+wUdCiJ8AHRLXGIVIu@vger.kernel.org
X-Gm-Message-State: AB4q+uGGQggl7rIWZTlAO+MvdrPGY2f10XHDdNZpVrjn6Y3ozrmM+K1g
	8t/0EFA8ELiZu5zUGVXY8J4WIaCsPObEGb8LTNpRMiji494zLVCqJ/iLJA5UeVkysAU=
X-Gm-Gg: AZFdTZcQ9Z3XURiTWGVTELGFD+NeV7eoKgAgrQyvdmotSoWAVE6Q0WdwtHvnWlCBdi1
	ACbW+dpV4fk9JUpp3252U2h26k55rAhxWHnRchL43JFPVNs5A6fzXXS8IFfBLMkwdOeE2mc1Q4z
	48V/YZJhNPn4ProVvZKahRDBzcYIu6UcXKdRcIzR8gBqkH9Ie5zS7R8HALKrxHC122RuIQ3OopV
	ttE+oH8hwXg1FYLJ2ukZNMnZFVR8wVJfYibKVmoCasm2PFRcwew07q/7Pdui6xhv04oeyG+IqwB
	aYeThx6BKD1zbgz0Jd383WZ8vKscoAPp8fhNcexgXANni3TV5tPtZbuLeCCsnWOCkePeOh9Fa9U
	n4cV6OaZm1fNcSCtMSDGlUQOCgjgYxX8GwrYm0Gu2LFQP/IrCaMh9/5aX+k0j9TGXW8uIeOSCbG
	Z7ZotRlR5sWcqzi4Fx6hb9ZO+mwf9+g6VG69nxMkARO2RhJzN8CeFbSg2+hwbx5JrmbJ5pD+hkA
	nOz8josB2K72GrF3yRbpqNTMczDHoyk9bmaxm5Oq7Am3HozBUXAXXBVQIuFREvf6a0CJYsV3sCx
	69GFyp9MRjq8fMlY8otiNlCHFn7IlPsZNUiIO+xHdPBa4dEqw62huip3uvpIlDJCEuQuvV3w
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr21844565e9.9.1797500272115;
        Thu, 17 Dec 2026 01:37:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:48 +0100
Subject: [PATCH v2 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-2-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=735;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=+O9sksb9FhfYJ3H144aevux+xig7gO8ykU2Wol3xg3s=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61tagTf7cJt62Ln9EOwfKqjH4FBjrSzxQhjlq19
 Yugy8LWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbQAKCRB33NvayMhJ0TZ9D/
 9h0LMeiUo0KEqUBg7jcNtFUKNc1a0sSGkdE8abnKNwzcRBpSY6Y+J8P9+eJ6vz22caQZ+oiQbOJUOH
 n1gGK8WLBh2+cPWiwlfD2ekyjJU7CTyxgwdsgLxfZW6VJORzxndcWhGQlUtjymlLHsU+ZiTgwRbczV
 AxmbEkPKZyDJNYnMtbIzo7lfZkvYxJUzHie1jOGqEPzHmstPuzTvI6NMe/meW/BXwtOMJObD6w9IDM
 CTe9c+KQB+tGYziSC3bPo47jyzJ2Hmbl4RK+TjiBxIE2xQ+ne10/zi+5kd9J/EawrgJKzzpbXSlyRL
 SpalqbSexOcrdP5twyA0r9tGeqSMxQB3pemwAEbQScA1XjQbbDwFy1zVgDbEO336URD/DewzMHFd3q
 FqS46hBdUsg67Mk4Vm66wWr83SN2Mk91NzESlmpTSMcSir7chOKbftm3aHGVI/16peUEutuIr/6udB
 2zd6DdHeDksNbSz3LX258FesY95HI0ej00BiMCFbaLVt5y24iDbIeJ+Ku+rfZxl1d/ukJ1XrfUS+Og
 9kajOkseZzsrrxlhS3s06IAJnLmbMXEicwz4tFajFHPrVm+bHnRfImnW0mKa+fCGSP3r7JNgcTu5QP
 r3pc6Lyi04QlpKOC/DYJEHSxVpVlnFgoupuhc1unFrRf/boH1FCqO+Yjy5lw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e162c945068d 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1593,6 +1593,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

