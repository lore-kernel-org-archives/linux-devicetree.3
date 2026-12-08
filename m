Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724035;
	b=XyJI0OFxvmFIVi74IIiMFsAYZxAmHoEFf0XqxSxSBkQlkbf/dPzKJwpt4E7fOoCh4Prr
	 B0gInlcAXGIc3keuX4SzyyU/xl+G8Lg5zdfXHwC95FFuNFwY+ilU2mfZ2aUXWP5Jg+AYW
	 2wfs9Y2rJjq1nEZHJOqhGKHfRmBshD+11Wx0M7+pcGEpIGdtTddf2eNxQVBVcDqIFp9yv
	 RQwJOrX7FOJsCuvK7RMLfoYbnWrTdHWzp+J+lUKXmjlkAu8fIAGjrYpQhDJKNxsJXU1ao
	 Ti4GDiz0UWMxMbjA6f9fZvEekX5p79WKRLQXQqtY8medqIPug6okNyUvLFgDpsA7bhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
	b=3dbkvbaC93Xi+UYIp8ASgo6ujC4mMtIVhmGJqApf2niNPSikwEFdhX+zLkryC168zMIJ
	 B5VQMMYPyHPrtDKm4qd1RIScMR+b0EUpytmXTVJO9XqwvCE7MmkEWi6KR5DlOZOmwwxRX
	 OhIRl8l5ZjMUaPPE+++XL0JSOa7eluG7LupAxMBr+wVJwAK5FtQATNjn7HS/fgfr06E9M
	 Gc7toR5+KBhTqgmOouWwjL8gKcC7cakGfJcKa4dMMfhPsN3hn8kKcWoRsl/rxHDrNZEhK
	 6Zw16HDyqPugIEt2cV5sC11yg8ClZVTQqTfuIxpBk8LvHg+o5wLAASuC6vQonnLpBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KLpeh65z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EC2606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EC2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KLpeh65z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso3865285e9.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796724034; x=1797328834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=KLpeh65zRptDx2f6Nvcy/4qHFH9GUUoIIJwirugMP4YMq4gyIihpKjRuJl2Q1mD5Zh
         vLZwpIqjxzaNoaBQQ2WwccLycwz4Pu+/Y0czAyqddOrf1D+OMN/dw+rluZCnquwk8Wzb
         mofbCcKye6i+wH+MOgcscBsv6+UUgWaQlDzeg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724034; x=1797328834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=sNCQH5u8jPFLCqB4npjffwEDprN9OFKhrwdLZRmLRBpdg9tMYNRozlSdc7FOMDaR4i
         bt/krIOTfqf9EU/G4Kf5DWqfSus70hIS0v6TNMWQoAkiCvEQ8B0t2CqDNNog1YPtqUZn
         1mXPvFlDE6FCLTnLYp3Y3cTb3FiGSujpUvn9k3twFxPjui46c1LbeEo8o0rifgLUh5Um
         fFUELD3tzUncBI72XJcpR0bA4fLRhS/ExAVj7Bg4zjRbVaNepoki9RNeBkZTJ0D944KD
         QWKph3hSOWbkhGzQCH7LEPuChAerEZeVURhDnudoZ72Q3yoZc7RAavoYgLtdvHGxbn4W
         I3IA==
X-Forwarded-Encrypted: i=1; AL+hErHCfj3Qna/r5VxfGUjMfekyYJptnTpoHgszG39HTUh6HFIRK4z8VsXlFhGDQ3MUsPRdJwg0qJQ5xfkR@vger.kernel.org
X-Gm-Message-State: APuU4Z+SXKr3xCcdsTGbm8HF1v7uebDb3bK57bbkrCN4IzAHyFju+ltw
	X3SZY0PA18MCSjT28huFoU9Z6YaO1eBh8SM890OyVfC2raeSqJtmDx9+LX2up68LQdE=
X-Gm-Gg: AZFdTZekdnNS4jTlTiYtp9MLLt8S9JiVjF3LdyZg+alSGwW87EDhweZHtESKtHfv26J
	bQwkIhpB79/s+lG2HRsX2o0unpNvqBYPrc6hUzX/NWZ1/2XE2M6Q+3o4Qg94lrMW06Cf1BENbW3
	eCE7whV1nQMspIEXX+s0ligshGpgSXZxogKSXIIXdIeNbdkZRKW1EIiEhImeU8hhE3BF7KP0+f/
	FYyHs39wYETU7IrXXWjx5zWE47k1Bg1BdNFkMvrkbt+NcEJXMeWeonL6Hc5W24j1at5Sl4IorfW
	dOh1BQH43C3nY03lOhTz8s00YkiK28RwGLLYwtOlCF4L4ykQKSl2jDMtppV2p9PpIv9iWUX2zhl
	oyNUIVqOI0MHZ0KJvbUEVnwCW2gsm8hNlUTRtniBpms7xmGRNtMFPkRFgkgU+PDZXNcPxT7u00m
	tguWsBedjPu8M/tEhEwjf4ZwFtbB2icjdAMfXZ0CgKo9GZvLFSCfb+fAZm0VNUVJmS/txJDugVh
	hLHY+fQEEhrhfyFctdraSxWcn7qMrRoDW1jrbeSpUPmIMqwiTKsHbcs3ifVwUX+cynY4eat/rWU
	cR+LIfZNUPZGoo1NddLu2uTH/HK2QN8oTXMp61cDmO6loTUNzDT01pugg7LZd1mWHt9D9q55Upi
	J42rljp65Cwo919dzgX5YLXJbhQJBmkzidwl5fjIEZAYzwyuAJQGx8FN41h3CrYPdoNQWecu8YV
	pPMRIXyv9SdBWFuE8uGk8mEVF6hgcGGhZd
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr257133235e9.11.1796724032228;
        Tue, 08 Dec 2026 02:00:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm65668905e9.6.2026.12.08.02.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:00:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Marek Vasut <marex@nabladev.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	linux-phy@lists.infradead.org,
	Pankaj Dev <pankaj.dev@st.com>,
	Rahul Kumar <rahul.kumar05@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Christian Bruel <christian.bruel@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	devicetree@vger.kernel.org,
	kernel@dh-electronics.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY
Date: Tue,  8 Dec 2026 10:59:18 +0100
Message-ID: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260902141312.649406-2-marex@nabladev.com>
References: <20260902141312.649406-2-marex@nabladev.com>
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

Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
the onboard hub.

Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Marek, patchwork (linux-phy) marks this series as "Changes
Requested" and the only review in the thread is the Sashiko one.
I can test a v6 on the EV1 if that helps.

Thanks and regards,
Dario
