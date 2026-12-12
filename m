Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100944;
	b=TyGqxRKgA/wwfyq7a/bGxCBpEr4G+GaZCBxfFaYuRdguoI15EF40hgNvfMjPwaghUptb
	 In8KWXYWQVQiuizhBz99aKrVev4IKZnmeGar9xLDkLSHgqdvGqnivfDeGLtcK/85/HqyO
	 +hKAROL9iZVpudyXZ0PdO0Lb4BYcHKMhtckpURULvTB0lpM7fMGXrAgq9Z9y/iXJJRsxZ
	 nyCUHR8bf3bBudC1f6Qtrg8sJUJE2rKDRozL9yVBs4iOfyPL2VKtnP/xQWweyA5egxhLq
	 oYZni09/LB9Fsp0ebMLs4nYLi1YmQjiNuVL62/vsTXAhOKW4oNx33TbWVSGMh7pwGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ctBb3beoNuWAZ9Y+vrhZHnF3ZXcd8ABFbUuZr5BZlTY=;
	b=H+XPI8qr3YR06FwFCZvy7IIPDHDJ/VsZ8JSP5zmLz9rEho0Rbic2F4RNnyXVH1Iv7hAb
	 fh3jWMVuhTwRolRK2D0wuvSo26it2E9j8KOokic2h8UJC91OcWQa9+PEhYg4Q5n1bF8pk
	 /Spbev/q9UYxhjoHj9AJ2PP13Jp4RXTRObwAjYKi3OnpflP1aCzTjZOU3f6Mm9v4RxUAJ
	 04kcrt2NC9kKMy4xcB9JaWvJFJok4OIvy5+gjFXSzqw464+1TWdQ3LrGiViTr8yLdcz0l
	 QVOLJXyjp7eoT+d7IQkHCs0Qw9myIGDSYuHakUbHvM8MN/+hDfevJP4GTIFlpFpiGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyUQdeqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1029D606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyUQdeqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9B41F01562;
	Sat, 12 Dec 2026 18:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100943;
	bh=ctBb3beoNuWAZ9Y+vrhZHnF3ZXcd8ABFbUuZr5BZlTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RyUQdeqIqh+dNVQ3r9AmrqEhPBVAvYsGnV3MCxHi+7VN+B7xTdeIsVe/3RzJbFWIo
	 VfKjlF5GZlntR0LHShbI1a4MvEHrJXE+LXQxJAsVgxl+Pdo9b4eCD5QXGQXRCwmNVv
	 twTGcWXZT0MC7+o4t3qUCIXoBGI3C1fkP/11pIuBS2+5VsaNfh3cFi7Y/kd+t0XCd8
	 E2JxFwqRRUfXRrQ7kZyFQWjse9aydwmO6Rml2AD1L04aqelXcAJlyU8VJXt+mjBx+a
	 Qn5+6Nnf2pmkeCOCKbsFgAZghruw75FYUrp1DBPyF66s8zsJ53O5fsQtFp+iHKmZtf
	 04nUJM52MPR7w==
Message-ID: <sashiko-outbox-265905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-6-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-6-0570a9844237@collabora.com>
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
Date: Sat, 12 Dec 2026 18:42:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: dw-dp: uncleared AUX_REPLY_EVENT before
  synchronize_irq()
--

commit 3e4c3b2bcb48e2449ba602d1024da2638b7a7142
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Fix AUX transfer timeout race condition

This commit reinitializes dp->complete before starting each AUX transfer
and resets the AUX controller followed by synchronize_irq() on timeout.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index 10777ac5d0005..5a1138d7fc520 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -1491,6 +1493,10 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_au=
x *aux,
>  	status =3D wait_for_completion_timeout(&dp->complete, timeout);
>  	if (!status) {
>  		dev_err(dp->dev, "timeout waiting for AUX reply\n");
> +		regmap_set_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
> +		fsleep(10);
> +		regmap_clear_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
> +		synchronize_irq(dp->irq);
>  		return -ETIMEDOUT;
>  	}

[Severity: Medium]
Can a stale AUX_REPLY_EVENT still complete the next AUX transfer after
synchronize_irq() returns?

DW_DP_GENERAL_INTERRUPT is a top-level write-1-to-clear status register,
so pulsing AUX_RESET may not clear a late AUX_REPLY_EVENT latched after
wait_for_completion_timeout() expires.  synchronize_irq() only waits for
in-progress and active IRQs (IRQCHIP_STATE_ACTIVE), not pending ones.

CPU0                                    CPU1
dw_dp_aux_transfer()
  wait_for_completion_timeout() -> 0
  dev_err(...)
  [AUX_REPLY_EVENT latches; IRQ pending]
  pulse AUX_RESET
  synchronize_irq(dp->irq) -> returns
  return -ETIMEDOUT
drm_dp_dpcd_access() [immediate retry]
  dw_dp_aux_transfer()
    reinit_completion(&dp->complete)
    regmap_write(..., DW_DP_AUX_CMD, ...)
                                        dw_dp_irq()
                                          clear stale AUX_REPLY_EVENT
                                          complete(&dp->complete)
    wait_for_completion_timeout()  <-- wakes on stale completion

Because drm_dp_dpcd_access() retries immediately without sleeping on
-ETIMEDOUT, dw_dp_irq() can service the stale AUX_REPLY_EVENT after the
retry starts, waking wait_for_completion_timeout() early and causing
stale or corrupted DPCD or EDID reads.

Masking AUX_REPLY_EVENT_EN, pulsing AUX_RESET, clearing AUX_REPLY_EVENT
with regmap_write(), calling synchronize_irq(), and then re-enabling
AUX_REPLY_EVENT_EN would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D6
