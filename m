Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873164;
	b=i3sxVRRCJUEDVGZVMvLk9mc0RU1eD9zQziEeb/jYIi4l+DaISyOgw7aaF0gk7XuAnt18
	 KgLKayBH+bfMzjz7P1MN71RNwKUKeSgrNHfbuWWhtEmcx9EkWz+9JsLAyIrGPONxGwWtB
	 RkzSTw+MWobXmIan0V7LP31hh+JMnjMVWAR348gJxhaWUj6+IwyvSXj6WrJosrqyNYEhT
	 dtp4J83rTWxjj9ZHGr5xPfch7idYmbw/n15y1etMUnOuk4Ms+qKHyxBifGiEU1ejbC+7B
	 x50gLgIeVo9fL8CDEAR5DoOlF3njm9aIUF95lO873+4Ai7jF6ZnllaucgoWeZPVNBtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
	b=NPU+Nl3M+tGkoVOqcHjNC8Gp5YECAXBVko++yfBXweT1jmUKnPFNnWPkLsBkoavjFXml
	 N656qbD8j2n4e86LlB79258S7PDW6q+y36SxrmHx3YxRla7rOF0IpwFAr/QfhcjPd3Luk
	 2iNieCmhlKvkLqilS9lbywCoI48BvZ6wlvLTFp9Xr79TnAQ4U+YmnGK5DGCXJa0CKYerc
	 tnJk1yHAtvyKXMdulf4csdWE4Ve0dq+rpUz1bkdcmCMGGoBJkiSM6Nzj0IgxglfVCJA7L
	 oZrBFeiX6sCxjwQyDZmEuBpVA2C4NEIEaRCb7l3NCJVSjW6FhOG43KPdhG3Hpr5Izbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C5B606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C5B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866709790c8so473618a34.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873163; x=1798477963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=RK1tK7YJwnKFs7k839nR/uQDvfLalwzcML/2CtLFrPlt0aGVG/uT8SD7EF4sKqcttx
         fCN/4T+o9I41ll5lycyfe0PmDFnE3vqsp3aYcgR9tEZOQcCwK48IfPbVliiBeWIm7+SK
         yYxN/OC73Kd2AK9TowKf3RkFAWt1rVLFFKeN/Xjxxfcqt4SuEWI+TrlmbilAHGm3Cm8V
         QCEkTgnt4SrdZpQx21iA3KYEWu0ojkV5u0zkiFD5elFesrqFwhuZym4HHNrZh9jJMxMt
         deaegYVjiosVP6yvFM5bdxHjjSemVFvTtyZFb7M2HlDeYrQ4159PK/eNVZdjxDGYvP2b
         QY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873163; x=1798477963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=eulrYrT+3K/C1VC+RfMLJAyFUgc7JDezzp4SkBtXoyZXyih+6B37WyVWYGUEqLBJrk
         Qud5I6CPsjIW0Lq8Ho8y9rZ5Qxk+G8b1Na2PLAvUXu/CI6htmj0dgIaG/AUmeUESRjJZ
         bRwBEePGo2rjotzPkx3J2H4N0prcNQcTvFy1guY02rwuWuB6IfZafzZJMdyUsYD7AehL
         3K1MOlEu9/Z5/QY/JhIDydr/aD7i36OIdBoobBtsM+amVKmTFdpAtFFBtHKNNY2Hebyo
         mL37ZqknVPGkHJbAmvZ8AKZZRkzz8DpXn8UwIENuHgqHl8+AQDk51JtIskEE1roBbJvR
         lmJQ==
X-Forwarded-Encrypted: i=1; AL+hErErQFead5BFgg7Z3GKwbpmPtePdeekQortRzJwkTY5q2jmlkInQIUUDr0HJWoxga0or044raE50wRR3@vger.kernel.org
X-Gm-Message-State: AB4q+uHKM7ojfUhbuotzQMou7SisIiyc+ohbX/DGW7xQpCq5Tmef4z5Q
	elGAHMYXoanZ/Ay71Q9I/boCxN3YfMspvkf0cZJki5h5UetzxvFEY3E+
X-Gm-Gg: AZFdTZe9DiJwxPR3m7hqLVaGvMNNUSx52on4RaR0ggy03Mikp1171aWty9n3Q4Za9IP
	nppu4ISm1vKyM2QcXMR2eVIP2ztzaD2QbllK9XIBhnrjoVv/m9Rg4TpS1WobGpfndv7g9GT6KnN
	0/90BF/2kueaSor9isBncfughvFUzIbOs+GhnXi5iaw7pKPpFp618xN6hOlYKm7/LxfqIN9OxXC
	1z2hMT2zG1pdBRzoDTmD/+A/hIA0J1vjTqDaizoCdfaooseUdigQuo192A6I4kXiyjPaCjJkt2F
	L1pbRJZcP9H7Jp1veOepV5qD5rVrvTJDoTT1YuXJ9/YLKi+V1jlO/L7hc4UrIZ72UW6zM7mg63r
	b9qxJpW+W2DJy98oPXvQiS6iAwBKRPozcXtqe1CEKPLaRwkfVSRWOxyDU2Co3SAoau3r9yzOEX+
	u0LBhOvZZWVg3bMoXeJ+neR9fWbS2yP3v9t+eNddF8Ny14d59AKj7JpeWHBI30hiStAyxQjoI9t
	LNohYq8kMi8NPfp96otMBhBhgOlU0MgfPef6viGA+k931mrcdstmNTY6O36wAW+17MHZs9QeFbu
	WKjdtwDfgGUuoBcnedX4Y6d0eV3TU5DgfinoQRnlbqlXQGJdSgO7FHIIsYRLDq1w7L8t+S0zK0f
	KTYv5c3SDORMo
X-Received: by 2002:a05:6830:a20c:20b0:862:c62a:aa92 with SMTP id 46e09a7af769-8664ba30c53mr4260407a34.8.1797873163077;
        Mon, 21 Dec 2026 09:12:43 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm4557980a34.18.2026.12.21.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:42 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tim Michals <tcmichals@gmail.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 11:12:26 -0600
Message-ID: <20261221171226.2103024-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102-warping-victorious-shrew-7cee1e@quoll>
References: <20261101185735.762559-1-tcmichals@gmail.com> <20261101185735.762559-4-tcmichals@gmail.com> <20261102-warping-victorious-shrew-7cee1e@quoll>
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

On Mon, Nov 02, 2026 at 11:19:54AM +0100, Krzysztof Kozlowski wrote:
> and here, same comments as for v2.

Yes, v3 did not explain why memory-region can have fewer than three
entries. v4 does.

Which regions are needed depends on how the firmware loaded into the
E906 is built, not on the SoC:

- vram: the virtio vring and buffer pool, a shared-dma-pool. Needed
  only by firmware that uses virtio (rpmsg). The pool can be in DRAM
  or in one of the E906 SRAMs.
- dram: firmware code and data in DRAM. Needed only by firmware linked
  to run from DRAM; firmware linked to the two SRAMs has no DRAM
  sections.
- trace: the trace buffer. Needed only by firmware that has one.

So firmware that runs only from the SRAMs and does not use virtio
needs no memory-region at all. When the property is present, vram is
always first, then dram and trace, in that order. v4 says this in the
binding description, the same way xlnx,zynqmp-r5fss describes its
optional virtio regions. fsl,imx-rproc also has minItems: 1 on
memory-region-names since commit ebb21cc5d1c0 ("dt-bindings:
remoteproc: imx_rproc: Document memory-region-names to avoid implicit
ABI").

The crash interrupt is dropped: the A523 has no line for it.

v4: https://lore.kernel.org/r/20261221165702.2096171-1-tcmichals@gmail.com

Thanks,
Tim
