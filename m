Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421856;
	b=knBtZxdpGjrykOe7f1WOJHpmCIB1gl81DW/sS5TBqLBJ9Olg+oTfxuHxIrRuqUAAvAMs
	 1vE01RZ/NAVgVlRXeHqwZFglDVLn6CFGuPluWcS4I4kSDtykYk8MopNTAYTza+y0VZNJ4
	 8xK8k7D0RvfpigK1U0iijXHRkqwbk+6WJKuxWYqUmFV0aKOWl2n8n5x2ntAcBWkhD3bJz
	 N6/Fj4uvDt9xnNPzYJFf03+EUfsddWzwcOrI1BbUBV36KF866dvOc6Vt+bQkFiEtOu0WM
	 6SDaEoAsa/LAATjttNEG0fkrYD20UNvaBAktphLTkmaFb2D8/8hzCBFnIJWlJnAVhQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421856;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cboPnceN9WdlAwnaF7lM6r9Tb3Sm9wrWqaJFq/hV/M4=;
	b=H2SL9fZYh2qkf+6USZb4ra5RbNHO/dPy/c/IjIMC2JZQ/ExOmbAb4W69UDAEtLeorDPV
	 DZQkR5P9+yvND2Sysbz6UldEtY2jPtsT0h9ETU1a6MgSGOtaaAyCXqjSCiRcWAp+pA+84
	 7dzbtyACO2UJE3yu+ZUVa6v8IDHnJMTrBwxHNurctLgDNojCHYUIkKfUL1wHIMyj22Gcg
	 MhSKlRAbOufdLPW3C9ziN+WgIaZNqbuMZn/yxZAvp9Y8m3NJJ7iY2n2tMGoOvcj2WUzp1
	 xSkOI7iGZXVAXh4CuIbi3G9WmWtsrivZ+fXJXpUOu3nFSABckTZFuAMsmWrXZ6VL6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgErtc0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A7E606A336
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgErtc0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497721F0093B;
	Fri,  4 Dec 2026 22:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421855;
	bh=cboPnceN9WdlAwnaF7lM6r9Tb3Sm9wrWqaJFq/hV/M4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JgErtc0FZvEZoEf+YZeUSF6ly17RAYX/aSV6HJ6hmM3FvcHt+BKn5nMgkkv4hdUk5
	 g1HNU8hwOoIAhrX1GY9hnSDUm3ZMsuG/qDddNW5nG/c+yDrkCz78HSJFVSGMVC6izy
	 QGgLlZp8ks2bY5w1h6yOoHaNsjsOHD49xUpLpw1KB297hHJHJ+NE0HmDLvMQphsL0l
	 U8uqFzNoaDjhG+kFAtqJHtQo2DP/W2aJles8Pnholo2wtBphFI3H0wuZWcaZhRfuYq
	 2Md1ytbleDSKk7pNhC9u8DJK0knBHX8bFX7uKnA81i4XXfV1G7CTq0WcBnxRojjHAb
	 R2wk5uO8BwUnA==
Date: Fri, 4 Dec 2026 16:04:13 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711
 and BCM2712
Message-ID: <20261204220413.GB1323955-robh@kernel.org>
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
 <20261204204446.GA1192239-robh@kernel.org>
 <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>

On Fri, Dec 04, 2026 at 06:30:45PM -0300, Maíra Canal wrote:
> Hi Rob,
> 
> On 04/12/26 17:44, Rob Herring wrote:
> > On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
> > > BCM2711 and BCM2712 reset V3D through the reset controller and have no
> > > bridge registers to fall back on. Make "resets" required for them.
> > > 
> > > BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
> > > remains optional for them.
> > 
> > What does making resets required have to do with removing these 2
> > chips? No need for that to be in this series. Why don't you just remove
> > these 2 chips?
> > 
> 
> This is something I also asked about in the cover letter: is it allowed
> to remove compatibles from bindings? I wasn't sure about this due to
> backward compatibility concerns, so your input would be really valuable.

That's really a question for someone that knows about the state of 
these platforms. If no one is interested in these platforms (not just 
with Linux), then yes.

Also, they can always be added back if someone complains.

Rob
