Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342302;
	b=XNvK4CfQQbqJiuD+9WC42srm6MELua5zX2EeedxYbDbuXTV9NRH5zkbNrTy4mdVo2DpW
	 EAjr583949djOW4DYcwc5rBx0/BYZ+uAYBbaHP6qSmSV4nHAttZoo3YxnX3+frhlpuYY3
	 zNB9H1AZUrJGJUPQleVQzojM+v4ha6fJME3Rg+AWR3oqJxovA5qhBaXfRiMqFq1ZbhzSq
	 AB6ppY0p+HkN7tiUEPmLeBsu6ktty8LUCemxhpWX87TTdoueSEcYVGbHPhIk9rhOV1aWF
	 R/sL1CEAxsAbetKd/lX8SC6Yp4CIXa68ASUhRSR7R7KbbCNCwJTkdQwLKgLb7H/oJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gVoF2kpMMpdjSWNr4IeejxdCg1cQk53/2HYvI0bDAlE=;
	b=i+donPfa1jHpEs8gNdvrUWPNxqbUtszFxJBhdnhDCkGZd3EYrWWLYqecGxpOb2oEhl7I
	 1lXQsih+wQ9iFBwLP61EIwLvWPR91Fo6gLq4Vu64UygCVBRWGET5iAeO+xp0b+UzesY14
	 Yf2GRbx1XfdnZqn7P/9uca7qxZxq21iU2aPz00vYb2oaXd5m+0cYzOEw2OqmLGv/spIqY
	 imIPXLD08L2vCy/PmdZiz+tJi1WophWeE3e3T9DfsTXCfxjLU0DYM9DE/ECZFqe1SJY2a
	 c6F0QujAb2gy7dZdlPkfOpZuM8ZpCaXxSWhPHPHMS2NrQUymLEie5StRZ7do0p4I2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAYSNbl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC99A606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAYSNbl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6781F00936;
	Tue, 15 Dec 2026 13:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342302;
	bh=gVoF2kpMMpdjSWNr4IeejxdCg1cQk53/2HYvI0bDAlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bAYSNbl06igb98kx6w0S+x8wLDKSLI3yfdqdo5XJAk2q36jNMsJVGr8K+UZHVAxsP
	 osCN+gi2j8EJSVzsXem9rr/JgctQN+Md4VIEzUn+AoKmKRlj7jg4rlZCjdeJhdWg0Q
	 rpauIHdq7qEfTml6Mc/Tj1PRWE5F3sEPHllR4bWsiGlUkuOQuz+w4uhfsFs+yX90QW
	 8+JVR8+csTlVXHPky1oHvIx9XzGc38Y+BVUrheG4tgWwQ9a5YkSv+j3vTSzZwvQrNs
	 Xd+RPRjh570GhXorp80iNhXXW0pCZfzltLOukCIliePOx1dcsVytO0wNIpKxRfEyZy
	 VcDLTAH+rPEfQ==
Message-ID: <sashiko-outbox-270712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/23] media: mali-c720: Add input frontend subdevice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-8-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-8-b8bde344bd84@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:45:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: mali-c720: wrong stream unwind in
  mali_c720_input_enable_streams()
- [Low] media: mali-c720: avoid DMA kernel map in
  mali_c720_prepare_input_port()
--

commit d64ac0ac2a0be6359c6f4750aac2d5beaf5cfa0c
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add input frontend subdevice

This commit adds the Mali-C720 input frontend V4L2 subdevice, connecting
parallel input port 0 to a single context input through a fixed route.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-input.c b/dri=
vers/media/platform/arm/mali-c720/mali-c720-input.c
> new file mode 100644
> index 0000000000000..b0b92e456d9b2
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-input.c

[ ... ]

> +	for (i =3D 0; i < pool->num_buffers; i++) {
> +		pool->mem[i].base =3D dma_alloc_coherent(mali_c720->dev,
> +						       pool->buffer_size,
> +						       &pool->mem[i].addr,
> +						       GFP_KERNEL);
> +		if (!pool->mem[i].base) {
> +			ret =3D -ENOMEM;
> +			goto release_buf_pool;
> +		}
> +
> +		mali_c720_ctx_mgr_update_buffer(ctx, pool, &pool->mem[i].addr, i);
> +	}

[Severity: Low]
Should these RAW input buffers be allocated with dma_alloc_attrs() and
DMA_ATTR_NO_KERNEL_MAPPING instead of dma_alloc_coherent()?

pool->mem[i].base is never accessed by the CPU; only pool->mem[i].addr is
programmed into hardware descriptors.  At up to 8192x4608 24-bit (~216 MiB
total), dma_alloc_coherent() creates an unused vmalloc mapping, zeros it
uncached on stream start, and does vunmap() TLB shootdowns on stream stop.

mali_c720_free_input_ports() and the release_buf_pool error path would then
use dma_free_attrs() with the same attribute.

[ ... ]

> +	slot_input->prepared =3D true;
> +	src_sd =3D media_entity_to_v4l2_subdev(slot_input->src_pad->entity);
> +	ret =3D v4l2_subdev_enable_streams(src_sd, slot_input->src_pad->index,
> +					 BIT(slot_input->stream));
> +	if (ret && ret !=3D -EALREADY) {
> +		dev_err(mali_c720->dev, "Failed to start input source\n");
> +		goto err_stop_sources;
> +	}
> +
> +	mali_c720_ctx_mgr_prepare_context(ctx, &input_cfg);
> +
> +	ret =3D mali_c720_ctx_mgr_start_context_inputs(ctx);
> +	if (ret)
> +		goto err_stop_context;
> +
> +	return 0;
> +
> +err_stop_context:
> +	mali_c720_ctx_mgr_stop_context(ctx);
> +	mali_c720_ctx_mgr_stop_context_inputs(ctx);
> +err_stop_sources:
> +	mali_c720_stop_inputs(slot_input);
> +err_free_input_ports:
> +	mali_c720_free_input_ports(input);
> +
> +	return ret;
> +}

[Severity: Medium]
Should the v4l2_subdev_enable_streams() failure path jump to
err_free_input_ports instead of err_stop_sources?

Jumping to err_stop_sources calls mali_c720_stop_inputs() ->
v4l2_subdev_disable_streams() on an upstream stream that never started.

Also, ignoring -EALREADY without tracking ownership means err_stop_context
and mali_c720_input_disable_streams() unconditionally stop an upstream
stream enabled by another consumer.

Should -EALREADY be treated as an error, or should stream ownership be
tracked so teardown only disables streams enabled here?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D8
