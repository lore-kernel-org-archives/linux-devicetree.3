Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974999;
	b=XVc79eOh1b10T2VoeU/Jcbpj9aVVypSKMnQ/hn6oLm5uBNhHrJaONC3fzfG6aC5FqRDT
	 ZCT1+uepXCgqfxnqyqblyXgGpIVT1FrXyGCdm17iH9mMPA00xu0PLmiygZRGeRtke63TL
	 dDHZv3IH12EN2xItzfzmcduJNiSpjijDmunH8HKoyiv8rH80rRe/T78Mtm/kqP7cRGDwn
	 KS+wqLz3yO53yaRu1wQAjRre5R4UgxbcCYnF02YYX4rhxwNQVaF5fE6kkIm/LshbNLoWt
	 fQmDqRw7sGvkppu49EFRToNGYjJPhT5ebH3kMHzl2GEsWs7EUeL5Qa3FqlB2ac8kKtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
	b=DcAPHRbX/LU6JWoJFVmbGXJjDn70yqvTil/8JZrIcE57+f1a1/jwXO9zgwYZpKepl1WZ
	 cAjceJYXEAL4hHwwNYiO8FEX0o7MXhzGaCjYZ3wPXx+td2dqJDL6V0hreVh5pH0tD88Cx
	 hD+g9nf7anOdpauP8h47UPXBEX7uCsQLmp9QIexPyxCT6+PqTZgYy9Kuo2IUp5niOr+vs
	 zariRQ24xP/ajhIKRuQefn11KL5RUuMn+lq7ScmtYdRndKqMA7lvOTA+3HkUNYHCA+4QK
	 qqTQTNhNeE9+UAk9PuXWy/lmDI13IZ57/v44kV5Fa/Bq8FwvvM7aGSZDlx5WGK3RPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5B5606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oek0FPYL
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso154656866b.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974998; x=1798579798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=oek0FPYLzGpi5gyX00nLM50wGZGbRE4Hcoa9KRRXZc7zHR9W0+xDdg4ap12NAknTjr
         FKc3fXy4ESlLCVuzN9XxM4q+NzWHhPWJ3Vf0HAy6kclfhvT+eeoKlTbLCr3V4kGYFb5v
         N1wcvPVJDKObzkCcXbadDX8dkXGnK9yObLtSkH6lhoe0xH0Cwx0RDD7PCubYQzTq/QfH
         MqIXGMJUlJgobG/lPUMR6WQNgROsPwkUqSYe1+X1OdxHEnVOgq/TDFcWxuVUBcNYSNfZ
         vaMP6SkrV+9ohrydydLhyx+PBHf9yAhws6zC9LO0Lu1oZ1tEGliN607hccEvF6DuMFsq
         N+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974998; x=1798579798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0/YuaOVJQERYM5O5kgxt815SJeRV9gd2haa+gFxPM=;
        b=XvRA609Lsoj8r0oUrimlvp/Huuzm8oeAa+8BwjBHmnxXivu6+gN7U0HGbCeysGEnJY
         yuZlebHVLA80gGlm3nGQHO6ihfHwQXZvhqvxQBXrRMslEdOIT1lWVKkdeWfxtAbUyODX
         2VUHJWgbBIearHvTCjCO+By1KML4qUSjYmihIeJDR1avlzOYYPWqx3EaVWl/eNnJFPs5
         S/+8M7FyCcDCJu+3k3W5Xv26ed0XOQizHbZTfuK2T6+WjxMSmsKf6KxSoBOqDEfFn5lw
         woyK795hGfzPdlLrTozaWwI714pIZYyL3ulAxDc30Plfmpr4j/pggKjP+7ZKc6iLekMt
         NtPA==
X-Forwarded-Encrypted: i=1; AL+hErHfyjjJ+132dkABslaZnVEBB+2y8jVPVVv7IyqWeNKAXi9vnuvB8v1xVb72qzDAa8hcNhIwNPFt5dYf@vger.kernel.org
X-Gm-Message-State: AB4q+uGv7Z+LA7+4TBIipQNIMocQslLIfRx3e5ZudDC3Bv2SSHDguwpO
	IYHX10qJAFPs5FMLQmCwpQYpf5NXf2pGzS1ZyvPsGLlm1+KjsqZ67yn4Jmxs2Epr0A==
X-Gm-Gg: AZFdTZdWA2fhfZ3Ox2T7kGC1xla/XoIGbpD3HQ5Dy41zAx/Fwy5n/OlFaqsRA97lfho
	ph1hdeqb52Zus/E4RnceEqaePeBod+QW5cnCnDnbviBI7HcLqHMaAIcCYmkLdlpCeFrDIX+AL/z
	s39bE2b+VIwz12qkkjzc+7IGHFIDD4abBOZWMNkCZ908qmaeA2TvAhWxlpc3Gf1UB7r/Atg6WzS
	GTvMJ2AEZTUpT33V7Vh0BXRPPwwgEc5VVjUFlE02cHEPjeTuC1WjELJQwvIAY2f4LYdxsj+E9He
	I0U5vzZ/a+a4+bjoKGsZMCEJkPtm/M09Wxt9eBl7BafCho1TrOD8xbEL1Ql2PWVd3wFtjR/C+I8
	KqJ148tdk6ogzHo7+SAyL8tWxffMDaUiV2s8Opn8pkC4e4JmaYaMiA99IfeLvTki6+McqXwwi3q
	q1kZY2dmbQ4eInu9T/T04I7q305fhmpZZDxfmKovOLm+eyyo8bHyM1lI+i3B8BaW9k0AWyKxNNg
	GpWZqvAFs75GoOQEXpDF1FEihWmqh749cZfLVjeHCm9o/222tJop9Fh+fdG3MvRasIUVR2Mq19F
	GSGGOZVnsWSyG5E11TnDO0WDspNACWUr8HWd3bcZjl3Izds/oSk0muyu8ORATmhTpOOjCT9LCAY
	SYzQNDrKxFE6fZzwIy4zD5d1pY1FbQlm5hCSDUYuYlzigQvlC3tcey7nQP1c6Gp0FGUy3axXeDK
	oEgM+9/FkZypQOcPvnwqYtBdaHJQ8gV9ykK8EC1Ys4Z1D/oNTsa4Bk7MqPnofdjVs6k20KrlNne
	3HygXcawXmMDdiX2EXN9A1y0qP3IuQ3Mf+v26NrbWk6wLfMq9RXhawnXikwqAv+GFeMwoOa+iLt
	Dy0DO2A8506crVYHcvCmjYW9sJltdLA=
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr229449466b.19.1797974997350;
        Tue, 22 Dec 2026 13:29:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 0/2] wifi: ath11k: read the calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:52 +0100
Message-ID: <20261222212954.1594349-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Many boards keep the calibration data of their radios in a flash
partition. ath11k reads it only from a firmware file, so userspace has to
copy it there before the driver probes. ath10k already reads the same data
from a "calibration" nvmem cell. Do the same in ath11k.

1/2 describes the cell and the "mac-address" cell that ath11k already
reads.

Robert Marko wrote 2/2 for OpenWrt and agreed to this posting. I changed it
to release the cell after each read, because a firmware restart reads it
again.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and no calibration file in
the firmware directory: both radios come up, and they do so again after
each of three simulated firmware crashes.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (1):
  dt-bindings: net: wireless: ath11k: describe the nvmem cells

Robert Marko (1):
  wifi: ath11k: support calibration data from NVMEM

 .../bindings/net/wireless/qcom,ath11k.yaml    | 14 ++++++
 drivers/net/wireless/ath/ath11k/qmi.c         | 48 +++++++++++++++++--
 2 files changed, 59 insertions(+), 3 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

