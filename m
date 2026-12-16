Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417174;
	b=esLJ/1mBawCWeGmbMNo/0ilv20VnuAdRmgkw7h32Y/Y89RpjzS1dfDR6jjJgqRk/nUdP
	 5tKr3LN7GfwBxJ8rh5FwromX4ie6yQNT5u7D2sROgoMt4PeT+81XWqC2WccJ8NpG7+ld6
	 36mdvIjLsYkFmPcTg7FWss8toxeGtqJpBdoHvf3yW5HZVDqtqOUk0uIi9LMUyASHRY5qY
	 +if59zK24qn4tpL00pKmHJ8I0kxtEiswxfsq1wdyzxI+JLy50G9LD80YqW7ilLZnPq2Mv
	 Yb2YJf9NrZh3cE/EIite9UOPoFdfOvUzLputVLqqlkAPjaWQRSqJNTiyQI2iGHKAvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
	b=GpSi8z2TxZWUCbCnCFYmmrLkMveigtM2SxvhDiz/273bnoYqTXXV/FrMK7oW0CQLGTwT
	 JTpyuFAFY6/z5oLU+sC+UKs+sn8ewdUr1OS/07EPjtot1Xo4a4f1HybpOX8MEew35MmhX
	 SuIiqpHxbx315CBO6NzxA/nIe2ftSm/1GdmKo7g9djJW2LwxJ5tVMkHBycTvn23LuJ12B
	 KIQR5ir4nru0en7W7Sb/1DGp9vcNah36YaH1LeQs/IGnRFlFaeaU8cWZ9VRPSHhpQOdzI
	 mi0qowbByObizO00f5pdSWkXHQHvGIMGfrikHXEbKEFfRFX/piiUDP6KI6HLYg+7IfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=in10R3xx;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C0C606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C0C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=in10R3xx
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2499226a12.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417171; x=1798021971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=in10R3xxG7tHj3xMTANo4Wxf/mcYf5DJECWp+WBsSIPHAYLP7ojpkh7PGtROLOMxyu
         2MOfqdTV4LzmM18KiMu/pelVcUIfp3EidwfE7606GwG1kOlLuX8JUsBWIuldSOwTTH/j
         uPFYM+FaqDWrnaSyhMZRxfvq5sTaejVE75Cr/IKjJP/FkzBOsPAe6WV3BImwrnn6L8dm
         NydWutkeZq9PN1JC+M3RTwYSLLa036BkaU0zeL6hQ5K0L11RGd6dGHWxNhiE2mCgZv8N
         TaYxTUmP5ATHlGnTYs2Uj2d9Tn6WNkjqg8lr0baxTPL8X1yhEBL24db57lqKBq34L4J/
         39wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417171; x=1798021971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=o/Fdr26vyHtIpE/njxLkAkr5r1aO3Ymd/mjApyJ9/c27K+P6yCHXOfpGy6STRT+UtP
         +5wn/c5mhAwZFMiIv7jpMcUyXIax+X4kVPFzbabscC8Oshf0PHE4QhVXEnNenNpRQALt
         Zdms2tRpe1R2lQd0RdvNftSFcetRcdbT8IanwWwlNUJU9ZsulYqTmDmaac2JVk3ibC0G
         plhEqn0qVs0sbRXy4HNzr0JrqJH95J4vAsL10WWUR3a79z/k4XhP7VdDWR1EPfN62Bc1
         8gCe5ZyPZ8LroDYX7jxtu87ToNpJkbSbjVF2oRbA9hC3Y+KbMI6iezA2MSiV+VlG8RU9
         wPUw==
X-Forwarded-Encrypted: i=1; AL+hErGwxS2jbEztvisoBz5whRP89tm9LwuFO4MAQt1USB4KrprV7Z6ru9ZSphyjLzN+xJNEwlXcJ6dlTSVu@vger.kernel.org
X-Gm-Message-State: AB4q+uHph/mYE2U8jDDKLz4xmWAB/yKoy92yu95rlBeSqrNgNFfmzUcN
	CDYsg/y0hIgAy3VF0FXaLOdy4qVPl5Ln+Mleo0HgXCbxmi6hq2ysN3jGa2EXE9Eqqqk=
X-Gm-Gg: AZFdTZdJa1lIRNKXkMO5zoRtk0dUXHeBAe4yX3kysI5A130D5OUQzPlb7Flzz+/GR5S
	PdmHcSdTUgkNVeqU8HFyk65Ke+cN4Mm43Fpw6wL2o80/2sEKZoYXBbIBHcdP1ZobPVwNE7qT2oq
	bzQ2FnPZ27+diineq0lEifaZSk3AgnEvtSTrdjc7qEKO//gu9a2heNzk3b804kVdu9bFBxsAsIc
	pYDR0eRxZYVLpKNTExEHb160ZnYJBsm2uKKcf2I9bT1Y6kivgoOenYViht3uL1RJrRKP3dbCk72
	szeKw0taGagaIZ+0OsV418jOwKVK4KzuCKCeiDKMmLQN6i9jPtObMJjbOxGjBYfdBI7zjAcOOyh
	QK7f6s9XNwjV8xZBEzxhxlneYaNxCqZK5nHxV1fhZ42H8uMGDywf4EsOTMDCT580CvBr+Ak5A0e
	THnVIJkEIG1VytojqZjDdYKXxbQGalAUBe9ngMz/S9qOOIMNVy1C8M/L3PWSyUL5Zsw99qks9J1
	XD4BNYUoSbA5d6AIHk3MAZ2wkPSgRcxJp1jWGiWQiUQzg+1cMDzOGBspoaYtekBZi62z0OK8fOr
	92djcjLhXtaIScNwzJZFQcIWkiTZQ+zUNFwnsQ==
X-Received: by 2002:a05:6402:13cd:b0:6bc:703f:63d3 with SMTP id 4fb4d7f45d1cf-6c95af41628mr1171385a12.0.1797417171137;
        Wed, 16 Dec 2026 02:32:51 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:50 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
Date: Wed, 16 Dec 2026 13:32:41 +0300
Message-ID: <20261216103243.345527-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
identifies both as v4.0, the same revision as on SM8150. Using the
SM8150 PHY configuration restored readable output on the Huawei
MateBook E Go LTE.

Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
fallback.

Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
New in v3. An OpenAI coding assistant compared the PHY descriptions,
prepared this patch and message, and ran the host checks.

 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
index f397ba3f..d6358daf 100644
--- a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
@@ -39,6 +39,10 @@ properties:
               - qcom,qcs8300-dsi-phy-5nm
               - qcom,sc8280xp-dsi-phy-5nm
           - const: qcom,sa8775p-dsi-phy-5nm
+      - items:
+          - enum:
+              - qcom,sc8180x-dsi-phy-7nm
+          - const: qcom,dsi-phy-7nm-8150
 
   reg:
     items:
