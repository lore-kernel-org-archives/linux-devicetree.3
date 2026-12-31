Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724008;
	b=SLf4ebyTXvlDx3nilmT7YqztGEcSWuu1o7ZWudztbaOV+W8ZHIRWMyvA6k70+coI1Qhg
	 ztqiCd2OnfLkwlfRQXrY8zpSpOKM6J+YUKX6L0sEUA3D58KIuxcphoDGPrzyXZbIZJuoP
	 FyxcCjkfxbvmj7+9iwq8uiDgY9BG47H+N+k4l0tlIsLpqREui1sIHLtzBes0duYlevrXs
	 Xi6QzLnrTkZsQEqaukw7CraTGG8N9PMIVgcU2q5zbDKfCE86U0+xU0anR810tM+LwwLpD
	 Az+GzJMkjguXPoFTrtGhiU6wYTLX9zZ0Mdv/6CWvESKCE841NMn36N9pibCU6eUymWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
	b=qIbqYnMAet0zE0s2EMAl+mz/MwbmWcJS80P5y+zGrliRPLt2P9s2jA4JftOw5UixYabJ
	 onwMFryUzuJATPlpNG797F+fXU/YwLcnyCaYRItUh2kXGPnJfyWCgyud7YZHFXU2qtDGd
	 WP2s2+RpZM+JYlD6XCc7PhatCT3hQvjBaTBwen9KP1NZEewIkEj6iiVpBo91Pavz5qPYY
	 qiO5aMQRTlPZLVfiqPuDQZptBsOtevz/TZUDsXn7ErmQ6jf5EidhWhmVsCrYp7o4DrCcB
	 VahIr+Zhs0UFOmMY39xO2VXeGuSr6Rpb32L53wpju9S53ehNSkSpTqmT0Egbw0aO4sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaDEntgN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A916606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 13:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A916606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaDEntgN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso57325715e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 05:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798724006; x=1799328806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
        b=XaDEntgN5/7hvpJo5TUHplSigZn6ESSrXk+FJBjaKdY1pp6FwBW/tju6H62A4uDNG/
         bbD+n2xxAOnxGI9wW6YIpYoBxX+VQK9UaYJWv7d4lMH4F6WLANF09MOgqF4PWIPwEpft
         oEAOpztnyroTiyVxS6weKE5ER9IBNVHgruRG1HjmG84VzxCWOmyBpstBV4a72Yok0wyd
         1VSEGv7VrtS3ADW3p4sosrysq2C/nMJNZEb8xZ+a812EqPAcKs+QMZQ8tp10J708SxMm
         gBW67oOZZ7orSPw1u3ouYA9vJ8hF9AYsX9vjeG0DE2lU/7vI5UQHqyt4FdKMzZvesjEa
         Q/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724006; x=1799328806;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xyyaXjUNfJtiM2mRz6RfhYOqRthpc0Fpf9KQbd0pbE=;
        b=0QTaLHpuKZx/b8AHQuVL+zxlr7U7+s3UrZoXLRts9cB7DfBX403IrhHClxmIZLZT/H
         CMoBcwbxKCq8ol5v5KUMmFbnTTNXfgqQqjeSX+PU9X2isiOXDIY/sBL0JhkojvDNEL+O
         eusU8vMgpEKMtLW2lTqKo2zQskqFKn8AO7nKY3eNBi1Ms7SW3T/JIyZru+4lQilf4KOf
         0DH9Bz8ARGiufZrEGWiITGPpu+Q8u3S5o+pOTrLSiFxRzD97e14HzD/0u/3EAAno8DXS
         Ekfyt/PKX/osuD2F87Qz0UmAj4lw4e89npzPh6Ifl74ZSB7CyL2p4MuBU4NNW7FK7g6V
         xISg==
X-Forwarded-Encrypted: i=1; AL+hErHenR2NStUwNhI5vmZRXFeLdh7cKJbpcKq/5HcjmsmcpN3MyOmbNFuu2W9J4UE1fRiSdmoTLmOuagJa@vger.kernel.org
X-Gm-Message-State: AB4q+uHcU5r9dIdK6AlFPE35kLMzVKjOjnnN9DBiNLDKk6vCpvUYYE7U
	IS7GO+aqT6Gm7mPgo77G6GeJKKjn2ohwLP+aFGKmqEU95A8SWc/oBVRqwNd+sd4NfY/nhg==
X-Gm-Gg: AZFdTZegz4Rl9E6w7DnTb+JjMQvNc7eHcDlbYcS0fE05qaY9fxKD6tPMm7XvluLZw9b
	/X9oSDaK/667yYXKtHLgb9Sc8xgsCCdhSbOED2XqTOBt/uLqLmBumWkqubEKuHcIVp6iYzpitQp
	IvT2VCq2rAWGIWKsvFl1oyKgjDBkgBCpjGUiHB+IdRfux+KB6V/i0DIS+3li0and2npDOJiChkb
	hcKGHYwANkTUSybq4ZL9JnMn+0gCVN0qEipM9pfw9ldzkWgSwznQj+QWS9TpttMIH31a8yDnFmV
	/+pqp/I8wFJb4lxNOWMPpmEK8ehH6owQDmneelRGEMWc/zObo+fhazWYFUnXiHKuchcbKbkzBc9
	hvH1t/G20Yx3d5AGFcZV1vyVQp/ssPE8THBhhKNKmoHxcLBClwwbEGMSfg8IHUOtWulErlu997q
	o7OPptiYfU97RisTJf0Oa3lanBhwOgM3AD8hTlm9gZ9vuWceBrhKMRu0c7F6cEHFZ49f/qjfeaX
	J/1rJCIYJ3jjqVE44ZCADfxsJSRY21Fj2Zj/jJL9q0R7cPgDgz5xD72KFcP5cfwGZe59Hk6txZA
	eHIpBz7yh4rhDYCphlO8y3/OcbYfJ6lrTM9fzfa2ww==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr413909625e9.3.1798724006406;
        Thu, 31 Dec 2026 05:33:26 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm649843325e9.4.2026.12.31.05.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:33:26 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Illia Novikov <illania22@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Thu, 31 Dec 2026 13:32:48 +0000
Message-ID: <20261231133250.58345-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-masked-jaybird-of-renovation-edaeec@quoll>
References: <20261230140407.72041-2-illania22@gmail.com> <20261231-masked-jaybird-of-renovation-edaeec@quoll>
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

Hi Krzysztof,

Thanks for the link. I missed Antoine's earlier OV13B10 series.

That series looks stalled for over 9 months already. I only see the v2
binding patch, with no complete resend after your review. Should I wait
for Antoine to finish it, or should I drop my separate ovti,ov13b10.yaml,
add ovti,ov13b10 to the existing ovti,ov08x40.yaml as discussed in that
thread, and resend my full series?

I'll wait for your answer before posting v2.

Thanks,
Illia
