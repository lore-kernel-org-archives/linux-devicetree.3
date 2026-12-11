Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964337;
	b=rIpGKnNYYjKwlNWsM7JMfS/VP2yNNSuAvXVakyJwg02Xs68ZRy7sVykhBCAaIDW+BqFO
	 SH8KtJlzlccUNmf/eYzVUTi1gmSUbNlNsUyQ9ozprtzRdYTVcOu29O6173RQeAZj3wyxD
	 Nlj4uQgXco0fCx5W8+pSPRPR+yLEsk0rzt9WoWoJmrLtPgXwnEQpC6jnhys0xdNPuQlor
	 cOiMD6cWAdCRzanSaa5wXp0K/VXldTpeaN1tfJ95S/nkHOAavdCiYFm+PxFVflbaewC1v
	 /HBfNR/fJ7XssedeNBCB/Ap/0Fti895QHnq17P+FUggGcZavrPvDk6XDNMFdY52dOrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
	b=o5feDDYtAghL3vd2lhtb9EDmHMCf9C7CN/1Qg6l/zRpHYfbQ2IziUgx4qEL58G4Cklph
	 Znkv02haVBeBMbD+iDxEdrDHJoS91HGcWKfw50eviOFl6GXJTIAR7m1P5fV3FCkXOO+r5
	 I7+EUUiZmsdaiDLoHddRYWIHefW3hX8QUFEf70uV7iAxmr+IFWfx8uWF6pZ5Tjq+mCeA/
	 OfOZbkocrRU7k6TLQMtJv+yeL6LKRbVvBlK0Iic5M4/yK3d3woVRJIakI0AnqI6w7JHoz
	 NGoGTiX7BE5Wu0uyXzCiDs0dkfVEtpYO9DzjDtCZKMfS5AgLZmDTxLjH5OhCP6ei3QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A69606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A69606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94965745d92so28398985a.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964336; cv=none;
        d=google.com; s=arc-20260327;
        b=W8w5Yrw8wtPbAagaXiCnibzc9ISOFq5wPlHYTVOVZqY6ozEjMJN40VW9pfDf+udjLk
         jFuqD5cs4rjqi2nNUBFj+wIyTxyfqYkBymM3J6wv5/eR/t0aeaGxMIoaotuWjCHLdzVq
         9FopDWo+/CG359Pd4d6jxW4Y1fZX//BWHyyaYM1RHGBf0qrDagvr0dVnfhLWCO5kXYdK
         Lfc4b1wBJZma0fVpJ4zydvqGZWsveP4ZdfqKD3ARbHdEnTli+1v2PxHpHsJoyMYs6EcX
         zP3JNazRiqKwwjQ14WBuSNSPyph1yKg19dFJiugo55D/PRRhanqA4heG6c8KHiGNJQTH
         llRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        fh=AVtKNyXI+5W3CuAeeL3yDIxYSnafXaKfbOrMotIr9AE=;
        b=P/wq4oBvS2DLD2x0WUR+rI4VLSxSqQvDFgRtObro1VgdijQnADjpyunTKZFBiscpts
         7xgceMeFPuaoi6X+nLQNQm2rK8b9skoM/DJeux/i4qTWYmSAC7+v5ymiF288uwZhupB5
         NBJ+jbybu/iXklwLEcTIenSrE+BZuYDd7wux/e1IS/S4wcCIX0U/MfQqdmWEVWLXWqub
         8Q6RuLsEKcSy6SkHxo8QiTcuZHd0KY4Nb09ACqM46ZiKexePO4fsDZjvIMwQ1HEm8DaS
         FnHc+LRxrzTsFccPoq2Tlj5WslTWV47yqQpwWJ4dO0fEkWiGb3dSrRDYIEy7Eqq1D8Ql
         F5dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964336; x=1797569136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=iTbXRkvGlQM0nBF+b9Gy/a+6AOcfPDKGQ4kNb3YZrHXAkbU74oPDvlQdLm7rv5BKlX
         MdocDOC+pp1XIOIlYWBOvz2/LJ1KXun8vhmuYD+j5ppXnuy12Ei+GfKW5vix/wIHysqN
         XlqmHmthGA98fqkE3ZSJGPJtrQhRJXLt/5PtvSAkCNIauZDcv+2KZDycRSrHUQZcixwE
         3UJig/0+dTXLAH1+TIDvyVzSzN5+tvRyYXHuL6Jx6X8tO+JtLWgWv4xCYAOADQZwiRMH
         ++S0FtXPGB95YCtUaSUWhC2imU8gp9dzDIepuRKK2oTqqrQDbbxtADac+SmRWVJCq4cu
         D50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964336; x=1797569136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=PEdpYf32DPkLXtum43YFcAFB+2mzgy6+4XoAOvdzaQs6LmxePuCdS7YJ2M3Qbg5gZW
         mOh/Vji9eKNzcBuwwpGXcMCjLfHGb3PcMyBxeLy06R2i3wux93EKDkFhzl2MsPaddvNE
         LqS+DGskAIIVR9bPjvP7g9bE3x5sxcMuwpRTJcCD5aaNR/cCYOe+m8ZyCu62sEKyC8vt
         nwMnVD9z0uciEc05QDsoFU3YPEbTBjZtPyFxwkOhnWVYRfpaB4mbXnr3OdQ4GGW8wE/6
         HEhev4zoivRn22AoLmcfP7ga5Y2JyPVvbp2sSXM6hKy9HmBKxgcGjlVA7J/HiL0wqgdD
         7h1g==
X-Forwarded-Encrypted: i=1; AL+hErEJqRpk0XquX3wEuUiNIh8M4kJHZgdCUZAG7WFfjdX3xB+YSwx44qToogqLawxEZIhrnKvijpiRXYg6@vger.kernel.org
X-Gm-Message-State: APuU4Z838LFSPzofmyvdPLx44JNsivhgNBv71PvHXlqXtM1zxwfjDxzJ
	mUUySbVk32gK+3C5KPsWJAXQWXHAuOrPe97xStSr5Jmjr+m1ygzCiVU4e/n4pDOT1GrEzNwNbSg
	QdrftsNW5FPQKFKMyhbUMZWKucXTLHRg=
X-Gm-Gg: AZFdTZcmL24dD+lzoYuKl5GcBTSHEarY2AjkryC3ytkJq6och7S/7RtNhIVohE0VOmx
	TdV9vOoC9ylHESHTuNQPanyWl3CHHxFDqBDiU1Rl52LHOrJ0luEczLr72xcpXfOQcWZ4dJJRF4l
	272oREOEhICvn48LQwtAArENk/+U/08Aj6t2du+1MCOvnbL2cXHr7Wl2+f7WVBbidd0UR4K3mmM
	zwcuX5OS3cksPmgl/XVWW9YjDwcNOghBrV5DRDRWrtbwRgJpaKebhw98yJhg7JnbvNeJzyPUfTH
	ad474higvo1FBEQjp9iHMkj6HsglUJ651+2dHS4ZOk078z5Iv2PybaY9efq+G9owaw+8s+ik08S
	4WOD65lE0/BVU7S6xsS+C3fmGgrleS3gUBkMYyNEyHrtomGXryg+5PEG/oPbRw8JFRa2X8HvbUy
	BkpgiwJrIJMTQ2ZG6k0byhLQ==
X-Received: by 2002:a05:620a:2941:b0:949:7920:9d09 with SMTP id
 af79cd13be357-94ae6ce4e07mr205663285a.35.1796964335614; Thu, 10 Dec 2026
 20:45:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016160700.3831336-1-sashal@kernel.org> <20261016160700.3831336-7-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
In-Reply-To: <vaif4BJtRCizzGlGyucUTw@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 14:45:22 +1000
X-Gm-Features: Aa3M54qPbfs_gokrQ6DKYEa9gXdnopLHe6erhK9t1w0x9X5JPyDzKLdNQF0m2-A
Message-ID: <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Aaron Kling <webgeek1234@gmail.com>, 
	Diogo Ivo <diogo.ivo@bootlin.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wrote=
:
>
> On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> > nvkm_device_ctor() stall until an asynchronous SError. How often depend=
s
> > on the board; one board fails on every boot.
> >
> > nouveau powers the GPU up with the fuse clock gated: since commit
> > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fus=
e
> > driver only enables that clock around its own fuse reads. NVIDIA's
> > downstream nvgpu driver enables the fuse clock along with the other GPU
> > clocks whenever the GPU is powered. Do the same: take an optional "fuse=
"
> > clock and keep it enabled from before the GPU rail is turned on until
> > after it is turned off. The clock is optional so that device trees that
> > lack it keep working as before.
> >
> > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > this patch, the GPU failed to come up in 27 of 109 boots; with it, in 1=
1
> > of 291, none of them with a garbage BOOT_0. On the board that failed on
> > every boot, 38 of 40 boots now succeed. The remaining failures are
> > mostly a register read that stalls until an SError; wherever the consol=
e
> > shows when, nouveau had already finished probing. Such stalls also occu=
r
> > without this patch and are a separate problem. The Jetson Nano, which
> > shares the Tegra210 GPU node, still works (24 of 24 boots).
> >
> > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > Assisted-by: LLM
> > Signed-off-by: Sasha Levin <sashal@kernel.org>

Since the later tegra enablement seems to depend on this, is there a
plan to land it

Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.

Dave.
