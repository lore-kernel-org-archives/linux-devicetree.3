Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282964;
	b=h5Qa/T84W9NEyjS5PM1cvjWH7XJtIJsVNOmUYlGE4xlzztqhoIls1HBMFPEA4679XvrF
	 XGcHqmyCy5lAS/d3c1aGFABIu3ps6cMMorOFIqrBm3zRhg5UHg+rPHzQsW8/BdTf00jt+
	 0I6v/DEgfR6x1zFxWRNCoAuC8f6exCNWQkJBUrH1G2ZFxu9QKwA6DqXqnczToYPgaNGdy
	 y53bE9N4E+l3FLpCipaosFobBWkQaVpjnRYaO15DUmDISm8sjhFgT9k+IzTkGiKo0vrzV
	 ifk0iAX7ZsEN32pkfYVryxTpNXVkXNL2iPZQn25b7EbnI8x+H6ww3JiKeuw0r7MT7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
	b=sh67+0yUd9UAS42QQpw1GFIflGEG8GuGdotp3X4Cs7B2wFoXEn9Hz9eb41VHrMlrDvLV
	 9BYLSP4Pt1WWic4omS8dVMAVXtgjfwPDmUDSaCw2dfxE5J8jwu0MD4B8r5Q2S6hKlaCbd
	 nYRXvpHaNQZC9Tvb/UV7md12hkB/lj4qJ226ubXjvS60iFkwMMFiTaTaxOL0CdK/+sXdT
	 ldePZgsIle0Ia3rGJUz1RLkhaZe70ERVNakSjpeUzS7gwMTIExEQdVBhdHNvGBFS1JxO+
	 v6Fm+T+24hv//XH8mf7PhGM/nWEzSO6yWbZYVpw6gl6QnPI5IdHkZbUpA4pokoZ4J2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fL7ZBdM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96C6606A326
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96C6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fL7ZBdM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso21696f8f.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282962; x=1797887762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
        b=0fL7ZBdMXj6QZadIr8sfJtjzPeNbEXac/NCyBJnJV7lPSklPZrUBkQJvVPdzkKoegQ
         2M4C7aBKW99wT7H9et7ydmaqXU/mKa8Xe5m5VfD+omckkcctTnLyEqdK4OHHHMS/mDoP
         uTLRF4YgDVsn9BjOhBALps7T3rlPDAjOyWbZoX9hsIqKrwl4adg3ya/rVy9UAjxZ91TY
         tgIjoff8Xd7Bj9NV+CYlewpR7t1CyBhujvKluErOjaiDmEIJcgHoq85kdqiWmZ67PHm/
         x5Pee3Tg0aYHhPXK+b3kD3cbV/ju1KqqruCscaVHZa95NvBDRxnGDGkZQwFH/wvJp3Zc
         TC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282962; x=1797887762;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkmlfbaTZpRnz41sHRCqJZFsm/AK5hk/Ef6JO8tsLDQ=;
        b=iD3JyFDUvIhKma7EYyTqyimr/nR5DLE/AHq1wuFHk4Iyj8Gh6PoPRXORl2hKP/t8Fk
         np4wYyEvHlV9nrD1CBntNZ1PXyvkwcd6OKQjEHQ+C+TK8hChbEXJ/oQoUjduJDFcRDMV
         z/8TUoSXdD6kFDheoNWTkN6oJVC1GUeIpfwr7CnIWk63WY6IT1HKj88WPqbT/57LpYM1
         MJfrW6aTWIvHSsKmReGAluBpCF4172L5JJyRrA5q5bAhVehu/V51JTBnfBN5tHtpNvBz
         UEq34hNgglkxSbOZQqi6ExD3m2ygLXAnlv0H28P2GYhLygGruzGzgixTvrx2AkN/ChcF
         bMJA==
X-Forwarded-Encrypted: i=1; AL+hErFi27unLwwF8Oa7Jd3y3Cfd7yyG806J08lcjlf522gXZzSSElfFGAu+GAXTxdZ3NQecD0I2gQLSVVP2@vger.kernel.org
X-Gm-Message-State: AB4q+uGNJuHk1D/2cfJ4o7GgDvZJVS5mI23Hjr8GAt1w8nSgdWUv3OfE
	sHY1dr9KUeJCqh+H0dtDyF/GALGAnHw+a0Kd8JCt+F28N9ihCCcBx2M=
X-Gm-Gg: AZFdTZdzjcWdl04u+tQyOqMlMxjqRbZEIw/deQeoPUfK8kRWcuWyX5+Bqlf7QHEqZW/
	MgqUOllaVvtnJt5R2ie16omgO2dgIuH7Cl0m1WPe0n3U7hXK4NRYzaHeHajql3wxfZrRkKFbIfu
	xZeK0oKUEQtd70vwzNhSPWHMKcJhHnu97NKfxECU6+DRAnYuC7OlHkQuuIa+aTL/O9xkZd37xh+
	2Y4BVNqVWTaFrxsI2u4umFQLavf4oySGr9LEI5pW6szE55RTCZInWrkPkWP0f56woX94eWC5fAM
	NGUIwe7g1bBowj79VJRkhuLOcTfNfD4jTbL0wY8hEqYnanKjcrijnzSg/+XPTyfkDCPxg02YdCc
	4C0Atf5HvMvh9ZPvxxEwuMqfoPUXX1v3vg+tosblpb1t1EofB6jvi14n5HWkTRmQDNXrj/WbySf
	kIk0H1cwkzwadfb+TNq98OlNGfN8Tepv/Bn2jbjqNzK+wQ6OR47WUR1fElJNdJHWTOwWqjJ6WGS
	0LHcwBKvj+hF3seICMXEEovOd4bs8cVhEVNpfEAEaaROTi+SQQtVQzjmcGY7j16ACHuKqB5R7oD
	NX8xVedKBDVJti+aOoEyF3+eGcUKHG8I0kRJuU0bRcORuqnQM7l9p6aVC3WehNkjTBwtKA==
X-Received: by 2002:a05:6000:1a86:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e4e51b23c5mr14062135f8f.29.1797282961897;
        Mon, 14 Dec 2026 13:16:01 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea1e9sm435956f8f.21.2026.12.14.13.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:16:01 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	robh@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628 video interface bridge
Date: Mon, 14 Dec 2026 22:15:56 +0100
Message-ID: <20261214211556.148770-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269283@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com> <20261214183334.133780-2-gianfranco.mariotti94@gmail.com> <sashiko-outbox-269283@kernel.org>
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

On Mon, Dec 14, 2026 at 06:44:40PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does 8-lane GVI on port@1 conflict with Channel A (TX0..TX4) and port@2?
>
> port@1 is described as the 5 pairs of Channel A, so 5..8 GVI lanes spill
> into Channel B (TX5..TX9).  Since dependencies does not forbid port@2 when
> port@1 uses more than 4 data lanes, the schema accepts a device tree that
> assigns 8 lanes on port@1 and 4 on port@2, double-allocating Channel B.
>
> In addition, video-interfaces.yaml uses 0-based data-lanes indices when no
> dedicated clock lane is present, so enforcing minimum: 1 imposes 1-based
> numbering on clockless GVI without documenting the mapping to TX0..TX9.

8-lane GVI indeed uses both TX channels, so port@2 cannot be used when
port@1 has more than 4 lanes. I'll add that constraint and clarify the
lane numbering in v3.

> [Severity: Medium]
> Can a device tree attach a MIPI DSI panel or downstream DSI bridge when
> additionalProperties: false forbids DSI child nodes and subnodes?
>
> mipi_dsi_host_register() enumerates DSI peripherals from child nodes with
> reg under host->dev->of_node.  Without referencing dsi-controller.yaml (with
> unevaluatedProperties: false) or defining DSI host subnodes, any DT
> attaching a DSI panel or bridge fails dtbs_check.
>
> Exposing both DSI0 (port@1) and DSI1 (port@2) on one flat bridge node also
> cannot disambiguate which host a panel@0 child or
> of_find_mipi_dsi_host_by_node() lookup targets.
>
> Adding dsi-controller.yaml at the root later would also conflict with its
> ^dsi(@.*)?$ nodename pattern against bridge@50 and bridge@51, so defining
> separate DSI host subnodes up front avoids a future DT ABI break.

That's a fair point on DSI child nodes when there are two DSI hosts
(DSI0 and DSI1). Before changing the binding structure for v3 (e.g.
adding dsi subnodes vs. dropping DSI from the port descriptions until
DSI support is actually added), I'll wait to see what the DT maintainers
prefer.

Best regards,
Gianfranco
