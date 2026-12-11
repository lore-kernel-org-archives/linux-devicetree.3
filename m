Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999971;
	b=5fehwlD0aryvkeBXXkbD++V3cqE9uLmwFJmPJQ+imXOe9mn5YMHLOdFjoCCUevzZlevU
	 g68NMPqGRUeAf/M8LXezca4LRgjIu9xgp9pxIq3VmBglgh2thmIZITc+09p+nOH0i8+bs
	 5zs/NCnd6fApJ6+5e9wfBQ1E+KDyyDK8b6K+tWYNGvNOp25kKlnXCauKeg9WjhZ7wZ1ci
	 tEVsX1m1wmatYGMbblYqfzJYSJp06F5NfWsAl/k3gMvuY77468GIsB/iWUK0+J9CBO3a5
	 VPajzBeQr4PzuSphCRRmfhuBO52mBJsG3R7HelPlRYUAxi9DLYvICDG16JcGgvbUHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999971;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gkd+9EVJR8Gz2FDMZNJCouRb7HZ6hyP2yQDJT0hs1E8=;
	b=SHwlCEnFXguCDuwy0kLc4gkt6q7xX1SOsNgPfd5WyPFaReXM+CJ4Leh2gd/Ziqwct6MU
	 sm45Rkaq4hZhMg2zqcHgkc85DRAcLcKlLYhGOtOM63WswMaghSfXL3nDuK/67OdpH0gYY
	 6hvxQhqYY/AGm3UMYOVH3hOk8OYcruxYoto4rc8OHd+n2AVdfrJ/6Mim2dI8caWmjXUgL
	 XaRJwMim7EB70mmfhVFhbZUss+dRjifo7aQXq9SZkKRemFEwLyXrSa2Og4ELLX2l2s6pL
	 kwKHvkOVMiYkYN/xKkRGeeHNZ5MgCGrWXUIwxN1egzq06zMeSxnmeus0eL/6fZwOjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gzhsE2C7;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964DC606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gzhsE2C7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=gkd+9EVJR8Gz2FDMZNJCouRb7HZ6hyP2yQDJT0hs1E8=; t=1796999970; x=2112359970; 
	b=gzhsE2C70SEBdV1uLeWZSATIENGMzH4YZKi/EiezL8sX5xhbatpNqEJS7nIrNSWWxKIJ7oDbBMw
	cKsput5PMa6y7H4H7wupfrmuGS8agrPL5+1yb4B7561zN9Mp9gxX57FHQzQprac2Yv8uLbcUx/+2q
	8TN/1chainy6s+DqVDx+VNgp8GIxtFidhLyDxPR2x7ndwcGYO27tmg3BG7AxLQuUOl+iBo835RF7v
	XRxM5N4PQmXxiMoiul2ytCXluLA/ZkIq89qV4jwxNxZNanll9DN+AxWitZMeIF/TRXY/cDgVm2JLs
	t2eiRVwjDa2P+H5NmT+p29TczN5QJF5zY4AQ==;
Received: from [179.105.94.163] (helo=prince)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xc1mQ-00000004tWW-2Bdf;
	Fri, 11 Dec 2026 15:39:27 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Melissa Wen <mwen@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nicolas Saenz Julienne <nsaenz@kernel.org>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: kernel-dev@igalia.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] drm/v3d: Remove V3D 3.3 and 4.1 support
Date: Fri, 11 Dec 2026 11:37:28 -0300
Message-ID: <179699984568.825179.1450448219110236371.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
References: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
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
Content-Transfer-Encoding: 8bit


On Sat, 05 Dec 2026 12:21:42 -0300, Maíra Canal wrote:
> V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) were deprecated in v7.3 by commit
> 7ffcc4fffb45 ("drm/v3d: Deprecate V3D 3.3 and 4.1 support"), following
> Mesa dropping support for them in 2024 [1]. The deprecation warning asked
> users to report on dri-devel and no one has so far. This series removes
> support for both V3D versions.
> 
> Patch 1 removes support for V3D 3.3 and 4.1 from the driver.
> 
> [...]

Applied, thanks!

[1/2] drm/v3d: Remove V3D 3.3 and 4.1 support
      commit: 8b7e90ad00139a5dc886335bc463d7962425d746
[2/2] dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278
      commit: a2ed11ba63f14b369c5d52b524e83a796338218f

Best regards,
- Maíra
