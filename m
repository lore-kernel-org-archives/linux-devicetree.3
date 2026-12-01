Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120245;
	b=xznL+87LJWpKjdMH1TruNAoTUchC3mfXHp1q3i1xRpPA6UZOplkOHD155zfX9injCXxB
	 K7mRPWjDjgelDU7WvZX66x0Qt/kTFZPTyyx4GZZbqbB+SgnqbZT78RTtmfU4vf0sDGP/I
	 1laqeZ/zVKpg1K0ypUxzRgJO3t0/2tLUga6BYOGf97P+KeCHeM4um0qSzs4HdHMKvFjPA
	 PcuppKh4isTM+cPselUUyboWRIg56Txg9m+3ELlzgXgiRkn6yRX0PnzaboDLuNtJLAIjp
	 sPF8N5vYV29dcoJGEYv8tUrIUFOx6o9s6VSEkZciOF0IShQWBky2KF6VzUadnIksErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120245;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=;
	b=BjFl1AbYEn/kbqL+bxEyoP+RAW4+KeUNsbNzLoUW4HAjXBT0tRPALMDz3QIZHXZU9B8H
	 DEsWYQcyTbveHTarU3+r/haZjC+/AjuPNbtQpM6sMowvn8l1hDFOTluZkYT/5BjGBkHio
	 vorZCwGGS4WOUqjW4BVY8thpVEFSTYrGw/G9yw1GGQUVeksX7RRoNFuWb8HbnD0PgQ7YG
	 R8Vj3CbEpRlZVqRQHIIpSHOZVDw+tXFaNDVYXLl8QFJ273OH5q6osSklA9syz+ZbAGOYK
	 v22KdnxOJp84C24ATr+P9Sk0oVQ3s+Jra6GUFkHUFoSNwNSr2yLqo/mmPai7pucYUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=btyH4qoj;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA41606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA41606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=btyH4qoj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796120242; x=1796379442;
	bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=btyH4qojZYC5SWQAWY8wWVoovcG+13JHXo6VPXzQcIzuxz4fTRi86I8+i63CeclF8
	 C+jTG49PF1bpMk8T/cDDewyR1ktH6HtSK/WK/RDSvpabpDShqiQ6qi+7pU8KpkkB88
	 6x2tDpE7TY1snxa7A9MzBGxpHyvUyadpR6PdXqFUxghnYkTNbGVRRKEHRFesa+cqKi
	 8l9I9pvGpyk42OiIFDGj9CRt4k5NTTc/rZETP0dFaz7Xn0JBke7Wd/kehXEzTL+nxN
	 iKUTc8kHoh2MFRsfHmO0kAkTeNsEA909SZO5YtHDBbu7YzBGpSJXmZaFpftKB5JVXD
	 pDShybSDn7giw==
Date: Tue, 01 Dec 2026 10:17:16 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Message-ID: <L7ZNnCtV6zRxG4eKA_HlHddjF7s1Qwk_hpaAB9lM3Kx03u72KyiZhUQQ5F0lSscEH5lAH9EZDx-zG6lbXJf8row03PzRiuwGdh-_ff14mF8=@protonmail.com>
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-0-7ba710b15657@protonmail.com> <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 8bfff950fe5a970cf2409abb99a9df65296b58a0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Angelo,

Could you please take a look at this patch?
We'd like to get this merged, because (almost) every mobile SoC has more
than one CPU speedbin. I will also respin cpufreq series soon.

Thanks,
Roman
