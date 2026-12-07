Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667287;
	b=PbckZMgluz7d0Q006W9Af/dySvqOxr4PUcHq6hAlcCZDWuZR31N5AxG/1aZxMDiHLlQ0
	 QIvs8tP0aIVm4llFzvq3V0Q3d7n0MK8EIlxZBs9+cipo32PY/1431UakxYDllZLKAxVsO
	 GdTUn/ATPBJZEdBKpWSxoe+PrtJYUSH4s75PzlWwjqd01mqRXW91o9DJ4MNI6Ci0n6qkV
	 tgDMH07173WK5cziqktMQ/Edm8FhBgqvY/smEUk1XyjLPXuLuXOubuGH1Ou4Ivuts4NJz
	 a2HIZXUa/o2qj70KmgacnPtiSMuC1NvdXZYmdyliwUOp24MvPfaPmJ0asl76YMH1HSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iXZCe+ld+0CbJ/w1Zv/ICSntMciIjt2ENkRRuJYyBMs=;
	b=YZEkCag2n9Q6VlKfDkI40klbudzgHtii9CNXkcxZQ5tqeZqU2JNvPOXjeBY8sM70hDr6
	 v4Z50GN68hVG5Wpx1A6UEyK5CSuZVaSKRDiwAvdkT65KtnGkJ8IS5CfVlB55LjjQnjYEV
	 X3YxlbzThb2/q2fveb/rANQsoXOeJlR55fPL/8BEx2eXZd+v6Abs9v2zfgOOzaCoSDHxt
	 rZj2f1n2B5luBgfBqAe3oQc963YJFZ2OaK2becjvC1xdDQj/BUM6jhGb/1qgw9oluNAmf
	 6hu6BbU/74O+MYlASfMioTa0qBSAOgbkNgPJT+G9FhDP9A01UXz8gbXtuBkE3T3Tlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0Z2g4uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733F8606A31D;
	Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0Z2g4uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78201F00A04;
	Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667287;
	bh=iXZCe+ld+0CbJ/w1Zv/ICSntMciIjt2ENkRRuJYyBMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j0Z2g4uwRgGRZ9PNc4vQoEQrttdlKUSY5SCWFNkvNqQIIua4suNIfbCRySWRpewav
	 Cm4GVz9e1Chd/URMqmpO4fDfym6LPU7wAlnLCZlTWP8qRUmZ5QCx6T0L2Tl7HubJXV
	 YCJLECCLD4oTx65T69ROCGn2uKdBdOZ9S1iPBQPn+EOVhMgAFFSXjNCh65M7+FgbON
	 jnwoW9OG+Yw7aijMf5MC4GZvCxcb6jWuxK0/t3bPt/OR+BYGK8BTSzFZcCHo+30nLv
	 qiebVhUBBYyqaTfC3EzgdYKLRw4wuOsYOOFPr4dz9stg/mkD9H2ypm3mBqX/Xsr8+N
	 c7vnLZgu9fTFw==
Date: Mon, 7 Dec 2026 12:14:45 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Ritesh Kumar <quic_riteshk@quicinc.com>, devicetree@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	Bjorn Andersson <andersson@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v2 01/10] dt-bindings: display: panel: novatek,nt36672e:
 Describe the reset GPIO as active low
Message-ID: <179666728490.1609417.13144325663920474309.robh@kernel.org>
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-2-vz@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126134508.320700-2-vz@kernel.org>


On Thu, 26 Nov 2026 15:44:59 +0200, Vladimir Zapolskiy wrote:
> The RESET_N pin of Novatec NT36672E panels is an active low signal, and
> panel-common.yaml expects active low reset GPIOs to be described as such,
> however the example in the binding describes the reset GPIO as active
> high, which does not match the panel hardware, but matches the inverted
> reset signal polarity overlooked in the panel device driver.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>  .../devicetree/bindings/display/panel/novatek,nt36672e.yaml     | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

