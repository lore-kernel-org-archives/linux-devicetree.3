Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416728;
	b=wCMJDD3F9jx580osP01NXmtycjCtNnbtipGgZBdsM49x0EItS3xwKuGkhYqtu865mXrT
	 Y3iiBqn1xnr6xLentvmTNPtilTNlQG85nWyIxsCtahzaFrKg7+8ps10PKO6C0CHueQODo
	 Cmt94N2eQspRnEmz1xAmI/1mE4n1WACeepDcqi4aXdHiHodF7Z0LQavHDq/MC0h8iQfry
	 JD+lub1C0e+jo78N93rWUQOcPsl2g3CXP7h5qpLxRvkKVEBWdah6lXcp/JaaZbGjLlwin
	 h+gO0Znn8z1sXtHB8OmxDWVTaE06pMRqV8n583/PF+n8n1efCJ5N+8TyscF7L/ymqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416728;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bixnCPtYL5GjQmEqC/S2nrypfAGumdgRaz+eM80SRJM=;
	b=FB9i26fn8qpt1BJSbvjZidODc7PIvcj9k679/5Ubd8ONHuw3YxwgOW5FKoyeGalk8cFf
	 NNsQvEXVSh0HrBIx/pIyrQfOEvzkoiSgL6gC0M9UMbeIxXyhoba0+0X8LTaqfnw/H0w+8
	 7W2fjYfFSnOKCORj1Wb1e5ghMkXv4NH8KcpU2aGKKgt56QFX/lBcC3f48sxz52GY9AdE/
	 aY45YGzgml20b2/86KreiE9DZBGsgCia7Wgcim4TNOhYS85B7yrzHcaVXygZbYL4mTudf
	 VmTDC/ISXwjZUwuIGuifRv2ajpIulxb655IPF3XfWGeuh7sOeLDc0k51reDujiSA5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tfd+/TR2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04B7606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tfd+/TR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FC41F00936;
	Fri,  4 Dec 2026 20:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416728;
	bh=bixnCPtYL5GjQmEqC/S2nrypfAGumdgRaz+eM80SRJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tfd+/TR20zR+mvtAZgaQ9fLEppK3K1SpYvfn0bNCh3wzeJHTmyTzCTP0GZnfTETIu
	 SL2b+D4Y795NRbVmpdxP2e0KF+luedInlXODlC7UWkUprCoPuZfnEwROe6P92T+WNp
	 JHkDHQzIQt7PPKkmGheP7CBtavmAvFTm5e1E0u3ObzhX4/m25B3rfv0mAwWFeHAd4Z
	 Aojn9LH5dveRTbqaZBwHw0TBz+Ht88+WVckVN8H7yeILuvG5p2rdOsuPlfgYk2n8YK
	 E5yE+FQ9aiXZ4yFmgh/1LEEbF08FPKvxTiHWYmaZU1RoyqVsncJ1kNgsOK4lMAL0Bo
	 hxo/8r1VsrJYQ==
Date: Fri, 4 Dec 2026 14:38:46 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: cpus: Add Cortex-M33
Message-ID: <179641672546.1191238.2190787022383537282.robh@kernel.org>
References: <20261122093359.69352-1-gerard@teslabs.com>
 <20261122093359.69352-2-gerard@teslabs.com>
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
In-Reply-To: <20261122093359.69352-2-gerard@teslabs.com>


On Sun, 22 Nov 2026 10:33:58 +0100, Gerard Marull-Paretas wrote:
> Document the compatible of the Arm Cortex-M33 core, next to the other
> Cortex-M cores already listed.
> 
> These schemas are now used by PebbleOS, whose QEMU machines are built
> around a Cortex-M33.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
> 
> Notes:
>     Checked with dtschema 2026.9: the steps of dt_binding_check run by hand (host make too old), yamllint and dt-check-style --mode=strict.
> 
>  Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Applied, thanks!

