Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398359;
	b=qxjL8T6dV4L4FjaJtw1yHyJyaRv9dI4Le+VvLOLFfZDeXIkRHr+xzcn5HaeJxRqSA9sB
	 vBbehY+DOJidRMM/lamg8nO8W5Bh8ZFVXvF4mjhh8brDMaeMGdy7NfNlZXUU8q7gh3bcJ
	 IafEtkvgvjJRS/2p25OdRiIVntrRtRd7nQl5QvHdTQ5B2+F2tNjOryhFxcchbmGUFnMwc
	 kU1egAClrZTbcih6ZZcejl4CKbzXksA9Y/pS1tJ5pLIs5kSy0daf1BkhcW6XhPg1KEGuV
	 lEVMq5Pj0PI9hdlafIwjlfH3X2Vc3jflzXJsjp3TnywI2VKR5TnMOZvty+gtWU1iQRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
	b=qCFT11eGKs56u/sv3qXHSzc9k6Pf+1XXhyIyCY9oGU6171EhSq13dIqIEZ1KwLl3+0z9
	 IgCZYWoW1adMtNf6FI9UtBa8e2GdEhk6Pe2LUWkPjmjiGjBjqm72yULY6e8hDydySWGHG
	 +F0WdGuNs6778JVYgwKPOldrpZsM8/CPaL01FkifFGy6egvU2AXCu8lA10+Vgi3sXMOBJ
	 JoW5FAHizV56tuY5mgq/mB0qFLTL35OgLzQcGcw9oDYhpmGJIF4MKrnJJm+23B1K0fxHT
	 Cy/B+Dgo+M5bdg1aV7/ht3nwP3YbxX6OoPtFTtmMoK8Ro6ysnXy0apq+XyFf1HMPjlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qhh/tov0";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206E6606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhh/tov0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so8835815e9.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398357; x=1797003157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=Qhh/tov0vtaBCEMaHSFpQVDmJ+4SGCEx6B8U8+v7ZBpimnW2Fjh2uH+lFx9pvcgeA3
         Eww/JunOGVYnXzPMjWVUAsmWtACqB28/ikMDGopu9jm1IwvxViXR3LQZ96ToR+TgG+UD
         sMDK72w0MR9gLgKooSn4XiTUpYMAfkahCrkjqmidsUE07blKlLdqXjzA9q8cM3eCqsSd
         OCJ5CDqA6C0j1fB0rPMoroJ1+hPy+QHGhvfNEHABhHeHoR7xx1/PQt2XD2Pp043KUTnz
         Z4m5CwuYqnypFsPyHmQk4U85e9138VLgR+zYokWAYI7leFvnYAGCPLeJL5Tb8LJqcwJi
         ybTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398357; x=1797003157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=pgvqWoZKgIRx+lzW043vfjswlX1KwCIQ1jccI9qy0exo1Nnj4jQWyLQ3cp6n0dTIgi
         LywmZ+I/x8DSwLG/XLdi7SsKz4KJ5ZbeP/btWFSY/waFHP0xSFoYInymFmddL+YMBjD1
         vtbRZeE3VnbB6hPD8qOP14eL/SsYy8uedEH7hMIXSZPv0BxzYXzLkz7udBUQzSndwpeB
         z0pcDCC9hf3Nh2Eg5G+zxRIT3/pSPI78gkCQIE58Pfwm/d3tUz2jPlTvBrYrXAuMDR/u
         +zJ23Y2zD/ibuXwK8BohfA6Hj5MuDLNk+yit1yZ2SLFKoFCI7qfBH2lJDk0RAlSwP1lc
         IdOA==
X-Forwarded-Encrypted: i=1; AL+hErGXYGvqQzg4G3a+bDG6Ree3NDj6Dj+/uEo5ho9x9kCDYY0uCC1J1ibx007jssrX5as1h/ispCNUCt5f@vger.kernel.org
X-Gm-Message-State: APuU4Z8xcH/bmtq+Wq0HBaioaUPD6sraTK4JrrZBDy6VlrYA0GsL4cLV
	PHb6/NNaJMieroeC+PpGkC8icon4qhwQHKdFGQ0oEV4nKRbFPPAtu0U=
X-Gm-Gg: AZFdTZe3EPctlP9r38mwdQKKgHxhOKvNdAOvKtAbKuGkOOMs0Hn3fiOituPFLJsFQv/
	L/HNOLavXkoNcnlmeQjpIbxRGzHrXu7d440AtKduz4o8U4F1tAC6RW4XuiHZjn1U3SINqBM++DD
	w48cMDwcNSupQSoKfez3OcmrRvMKecARNByf6LwM9E+Yvaz/5F8HHe1UOeFZCCqGVdULhYdCHtF
	fA3X+FmAA3+0V6FEp5BT9V56x6n6FsrHnl/w55L8Y2XBZ2NEa9efZFb5USnKaSm/ChT9LC9LOBd
	c0zlhYUXOpz9GpzfHm+AfVcrym+/U3wKR3STYiKVH/O7kL5qEleOIdJWBlYj6uQTAIWCu7uiK67
	CUbyTK5ga8YMSgEyEOFS26fDANveFs2QNwqD/uakWVJu3zVnVzFsJzBl318M0YjWStIIr7Dz0nK
	aFaFczRp6LuCJyGkWttUOE48afVteO2zvYXzlSJ3+mEyt9SV891ssfm4rlULkzZ+K0yjZRh4EgQ
	ekMMvCJR6s41FuQfgWBkSRLumud8DQKX7g5gOAQ04LNVlf3Up3imnPI9Kf3nRs4ljE7tXQ2M0re
	vxrDtNZfnMWqTkgI+TBHLo64aY9fXm3DzNGPgQTS9jNK7ZvORmKG7JF0XMWCgdvZMU7dnviPV4u
	6R0nrdpuDaxQh6lwQ
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr42962115e9.18.1796398357232;
        Fri, 04 Dec 2026 07:32:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.49.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm65722055e9.14.2026.12.04.07.32.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:32:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 16:32:26 +0100
Message-ID: <20261204153227.7794-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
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

Hi Robin,

On 2026-12-04 12:00, Robin Murphy wrote:
> If you reach the point of creating private abstractions of entire
> IOMMU API concepts inside a DRM driver, you should probably stop and
> think "Why aren't other drivers doing this?"

Thank you. That was blunt, and it was right. I went and looked: no
driver outside drivers/iommu walks the reserved regions the way my
patch does.

I am withdrawing the series.

The driver already does the standard takeover. I think the real gap
is smaller: the VOP2 is not stopped before it is attached to the
IOMMU domain, while the older VOP driver resets itself first. I will
look at that instead, and only send something if it removes the
faults on my board.

Thanks,
Francesco
