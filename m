Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613555;
	b=zaxT/TxJ4aElA0xfb3dWNWcVavmJTG/PGPRRfhuSZ2xdrLXoedKKxQiolcAz7jy8EqAD
	 t9SsnbSi+tzrMkaHe9ByEeFZRr/fp7HctS2nSmJvRCNF3QuDu2xUOT8rKsdZVKCAfJ0T/
	 a0iQJAf74lZzgZgsPzxCpj8XQVHdfTERCMWkcPsuEkG5mgOmosoiomDa457BVajT2tt3H
	 yqwovcSzWwFlp9zBhmXOP6RsXdfg3TkLg4gc6aDJnNzFn0d4x/+Tp+LjBDSgmGKf0a/jl
	 7Io3rCPujS1xsQsxPzp0BvpLrJUWdHKZ2DuIoBoNG5u9O0uh2dkadKHcl4sNoMoDfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SltAlrqa8TOL34IHSakJ989avu1kItVrtapRhl02heE=;
	b=C/VQE6qPmR37AYKX2VTw57Yws0Rn1BVU8V2+LiZ01KuQ9a97YLOvNDLdeUPqw9wSG9nZ
	 rLtzpYDHG5ZcffMC4Zsk+FlAyUryP4nUwa3bRnNQ4EAI42bdvMxcJ48e8rPnSh8nPQsH2
	 ArV1jK41Ac8RQ5Hqd7bdNlOlZn/hdd6Td2vQUlO7QY+Sp1Gb/MqB2QQL0ohPDYi9Cs0gm
	 XTypaVgk9R5mmov89vBmP6ytMCjBF50nm4uIdzFC4z3Hd22vzv59jNhotke/6upBBpUNe
	 EgO9V3Z0STlEWMTb9ksBpVVQzlGPg8+mqwHm9/L+ERUJlXxyPoh0ujyXesTnr/pP/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7hCQF+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB3D606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 03:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7hCQF+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82F31F00936;
	Mon,  7 Dec 2026 03:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613554;
	bh=SltAlrqa8TOL34IHSakJ989avu1kItVrtapRhl02heE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y7hCQF+7dXmGOMeGXCTU1aPXV2NCgnsIDkNYOyG9XfvmbiZhQU/4Cf1vT0rFuYjdo
	 0A50YHpYCgs2+sV5HjyL0xscNEuA0XRgbF/YO7lWykMe+9olI7LDoZyC5WpOUj3kSk
	 2KeBsBWL55BPdCEoF/MckajLDmaxcnKLlIpnV+1UHo/EjdwNzteYpRzqRXyhD3EHv8
	 5sESgnHtOSmAo7CY1Ms3aobsoo+KUEvKQSu2XeJdBfkTpC44MRVWXh9+pibIG3hZjK
	 ch9eCXlpQONhJAPI6gK+McmIZdpFtPC9qkVqBvA3hb5z63WEmnFhH/yddGP/hqGOlQ
	 dgWpbA/PMSWXw==
Message-ID: <sashiko-outbox-253197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/3] dt-bindings: platform: introduce EC for Dell XPS
 13 9345
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksandrs Vinarskis" <alex@vinarskis.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-dell-xps-9345-ec-v9-1-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
 <20261207-dell-xps-9345-ec-v9-1-682283292169@vinarskis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:19:14 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: commit subject uses non-existent platform prefix
--

commit b9474f517029afad036a041a6d501608e9442e1b
Author: Aleksandrs Vinarskis <alex@vinarskis.com>

dt-bindings: platform: introduce EC for Dell XPS 13 9345

This commit adds the DT binding schema and MAINTAINERS entry for the Dell
XPS 13 9345 Embedded Controller under
Documentation/devicetree/bindings/embedded-controller/.

> dt-bindings: platform: introduce EC for Dell XPS 13 9345

[Severity: Low]
Should the subject prefix be "dt-bindings: embedded-controller:" instead
of "dt-bindings: platform:"?

There is no platform/ directory under Documentation/devicetree/bindings/,
and Documentation/devicetree/bindings/submitting-patches.rst specifies
using "dt-bindings: <binding dir>:" matching the binding directory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dell-xps-9=
345-ec-v9-0-682283292169@vinarskis.com?part=3D1
