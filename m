Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417089;
	b=u96XB9mxVK5R7vDuqG148UXoU6TrOEAfobRiJezYPxTenSGykucdEDpdPILrzYpNkigN
	 XJ0p1vvt5JXI/OksfwWAutImmyPNWUXFgMMKWu6Le8Vso9TETD1X32ECVNWGrdWYwT0Dt
	 7zfLOKB5BUONARXbXjwpK7Fvnp+6Z2LyXiwyX1sS3YTza+DtP27SQIWkpp3lRRJGL73bi
	 QigrNfBXx2qeALPotXj4qcAFQOoLYvc6DLc8lwV7t5Sm5lanIyk5Nbqy5xZJnyuzVsTNp
	 Loj8Ypx1zi9rWbpt7TIHesvFsCDinNTRFAD7lTFuEeY/w2eeoYK4Q9dYk4zHxQRibvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=HplKe4kYdEOSMqAP1l3sN8mD+QINbw5gOFrsxIn0goA=;
	b=L59VwfSXzrGwnVvE6FGGGRaFILu2qakgy2J/GdjcKV84aZc00w/zwAMJrIqraQOZGBxB
	 4V313FTpfiNUTKO1H6h7f1oFeFd2pldgYeOVLHvYBHW+XgKsdM9spvpybSk7KVaYpJrBM
	 9srzEV0UR2nsYDnBSH3b+ofy3DfkpmWQfY9M+rqPi/lKV12GV+l4gZU3n04kET1WhhMlL
	 zX9IUrJuMHnxxH6sexwMmKXiHVxYn4ED9gfHdOmy5UrOyrSf+Inq61F9pmVjCcFpEF3d6
	 h4dWGebR3OHtlUeGJLrhb3/52w0irjpwHuWGmhZDWPbgx0tZXIcImPccR6+rYdSG2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OME+a6Dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41649606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 20:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OME+a6Dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A44F1F0093B;
	Fri,  4 Dec 2026 20:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796417088;
	bh=HplKe4kYdEOSMqAP1l3sN8mD+QINbw5gOFrsxIn0goA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OME+a6DcHqXqGHglMLl8q7D2yK/C4mB8k31GoHQtNAzXq1cft3sHJGo3TKJ/9vTSc
	 63ee0T0po/ipMjlylkmyEpa45cjNpjBtChPrgBpsgkTlF0te0HnhNgAkWhxbjGPRZ0
	 52aFEuZTNxPtEliIJ4U1W9ZcpF6f2rKrL8ycdXJHWMzfom2ylIWJO9wEG3T/dV/N25
	 up+GB1Q1bB4GUW1BhqRwIee7uawDzARXdyXxW//AUls2Tj4YvFZbgnwJ9jgujqfmHa
	 +cc/gEMjEy29YtWGYlFfehsXDA1U46ZwHhxi15gLDABAqgRGpMstHRnSjRWaLjjmzx
	 v32ClYVtlT/JA==
Date: Fri, 4 Dec 2026 14:44:46 -0600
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
Message-ID: <20261204204446.GA1192239-robh@kernel.org>
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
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
In-Reply-To: <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>

On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
> BCM2711 and BCM2712 reset V3D through the reset controller and have no
> bridge registers to fall back on. Make "resets" required for them.
> 
> BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
> remains optional for them.

What does making resets required have to do with removing these 2 
chips? No need for that to be in this series. Why don't you just remove 
these 2 chips?

Do all the users have 'resets' already? If not, add resets to users, 
wait, and then make it required in the binding.

Rob
