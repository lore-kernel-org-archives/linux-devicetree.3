Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415790;
	b=EPZlJpTUWq+vP6p4XlcXUWW0CKvqK2xUj4JeZ3MF22lZpdbwe5mf/eCJPpW/0PrrDiwB
	 wd2xFQVtxpn1P5Fp6ywx0jE3lc004JCfEIQM249FzQkZS31um6RNRuKvjt63F0h9d00/X
	 QWwT8p6A5npJ9ov93+KJd8yy/UCqzw+JT8tw8HNDdXtkq1rj6tTHr1MUoJCFVkkXBnbGE
	 ju2I6IPpNUJbfB2NREp/uWTBVhCTayDa5rLUWOzs3R4s6YTcS5iHvB0WyRjKsZPmGA2bM
	 VUfioh1KoCOfhthApAivWECfVHaBzsZZwwPr9/jj71ud4ZnFjlWUvBo7+ByiRCIhP3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
	b=a3dpQtscnsUaL8jZWEwcqrYWEuxgxDUfPKOuAkNFEG+xuLJcNRSvsgqtlLb8T/dY26Gn
	 Tr9A1q1hB1cya+poJPzsvV/CIa6OlzNmXX8rt4n3m1S//hGqj2fmTtPOxPsRcQLkZati+
	 dz8QhFuQekJbDpLmbEO8mmCNYsmSFAvdsFDEJ90lNmMAiacKJ7+mb8Smw0wbAN2RZGN5x
	 rk3UHovBDlSO4d6v494UTbzkYeeFS5qB+V3jh9/WTM2zvbdhDvVePIdsu0EbZG9HvclW+
	 ZJAq8Aa3JyU/0RmOBBKjv4Bgkl3HYe792n2gW9Kr5Z448Y8dsJfGvDykTD6xvBqFD5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESCqBkjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAC3606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESCqBkjv
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1143954f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:09:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415788; cv=none;
        d=google.com; s=arc-20260327;
        b=mw9yXgMn//hIGHyY4bEZUrGkpY7IC+Bttw0B3HyTTlT/EWosnB0avuCXzRc9VZ0S0W
         Nfb3005dEPLrRx4axnfwZP2KjT8jmrM+UTDcaX6Q4g13umXC+H948vBqImlp12SPXiKh
         dz6nnRo5t135YQI01lmtOTdozNnkwWZbbnvnNtxi8FLtT+8/xyhtL2HCZoOpquuAXZVG
         oD2ZJ6sw9/aYffz+zoNRmKmZ6pdqwvf0eKWZmO4O1CRgntJCf7IEKgWtsSLq+cVgKdVd
         8lQhQ+vyIgTy3dMcrDF9E13akfzi9XbSsG8tc0ogTFxf6vAUA9bx3VPZCTWTxtVWyyWn
         Mm4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        fh=ioR+TzE/wEneYlqfECLn6uto0BYioyx3RRV6+3tJY0I=;
        b=EH8x9IP28w4drS8aR6SslbRSjEsn6Bw8A9dM3Fs7GxzRa1Jj8ar3dzlklR/+oVxXOI
         wijZLYl0hqbA0TxcoUmlW1SfsMaz0gEAZsYOxN5x2Dt1NAbzUXMa6Muay4TTtRovglzK
         KxqzX7CuVVY1M4QcdMcD35d/XNmVB7SuX4gY0ZNt68aWoT1Tb1/rOM3iNV1VaNT3qPxN
         XRS3mAmSacyfo2+Dnz1bfl4CSsoTK7ScogLR1XIQC2QAxfCQd4VkyhEBPP5X1/eHVPzI
         xxOXwjNMxGawIOAwQYJKvPNWneVmzcB50NttQ6wXgipmS7YMNaLKlFUko/vhddImXSVf
         OXIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797415788; x=1798020588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=ESCqBkjvy5AolfELbEaxbl+GhmONgV60530dEYAY0ggd17Ytz1SHNHyZAywe3qEKZB
         bNS0LGrnSgSZVJPLvEqiC6SEB9fDviot28iaXdN9IE3UYhX928fg4ZM2xuR+oCi4Z8pF
         GrkLcgXcBcgZOE+B6Iwp7Yfn+e9DZs3MwW43HvYHBMriLOXN22YWtSHYPi9ZQx+dhjY7
         lSN109A2+BsAMxhttUiGp54T3LF6ssV0YRAsa6I0OolrQDnh++nGcslO3L2SfJNpTCO8
         +0rVGudEbGDQuzSF6dh2CDyEgemvHiuK9IsOJJdqR+wYLU/2SkOQY3l9blDSRqeClhdm
         erNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415788; x=1798020588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
        b=ojuodoMvGNq7JiV+1bS3Hh7lrIqLBYWvdfc6WaPD0Vrk6rF4zRPNXu7HhvKPT96zH3
         DxB+Arm+YT18hf+j7eQYK28+T77SXREqQXHX4PuSbweU8Qacnz0iUUDj7tcJiHnZV8ke
         ozA25+pvyLZLbmJegnrIl6dUwVHAUo2s3vyddcuyQj/JQN4qPWfxl3/gfm4wZlY9m8Ni
         CqW0PZ7vWQJLcHuxWq+Oo2nJm0Tx89WduXXUqOP3X7aiVtvRddbeovxVjiNceG28R2Cr
         KElHSYrnHSQ8YwqTZZkm+ah0XDmbi1uSudWRszLO3w1VZItx4d3f8duM4EoVW2/GNo4/
         EArg==
X-Forwarded-Encrypted: i=1; AL+hErH9u4MvfWf5MLbB9s206LysieccNv1koBrAEo/m0G18dwI28+EqW6PW8NhtkwuXD2kU8e6aUaovMp06@vger.kernel.org
X-Gm-Message-State: AB4q+uEjuoCeki1ufwTUqaQfnIQRaCofYw6LKcNqYtvt30YT/X0faZTY
	FDjS/3udywLcVBj+nm50j/yL9rwC1VTcb3b0b2OPer5jAgt0hitsXKn96zFNypZs7MbXJYzuOq8
	TNb3z6TPYunEEGlEjdlEJTfor0avRvsoFsHwh7O1w
X-Gm-Gg: AZFdTZcBXmtvqGtbtCNGCg0pxlVVfLp/NoXoeqONzCIOXlNiWN51XCdH6QjM2ELC8jM
	apagFO0SRGnOR4o1wzKjRac8dLAZgCgJP+tRKzGLNUoITa6ry/Mj7bjLzRnITG+nOoH765WwP1h
	FWInQH6OE0qpNFzwIVFOztzC63u/D6y7G1bo/BdFNZXcs+Suy/gygecDD8yzSDxOqmstbDUSBEg
	B+DZqkifJeJHruRvRA9xLVq4z3CpLqhXg4LNrnxLuDclcsf2aBNNOMIaGFrbhpgFRAajYOepW1n
	SuUCF7LfbqoUUricKtBCl0sH5CF6WyDVb/C3hx+GsPalyfa0AbexQyiQhvO4q/DRb5zYck2cCrJ
	K1MWq9KN9hvsrzymVnUwa+z6d1NfnlnR9RC2+VR6VmRbZ+5ZObwHbkJLFgwYL18VjiNetRP05gC
	pzByi6srrYE4yP7uFEQqEMe94OsLWrj/CZhQ==
X-Received: by 2002:a05:6000:388:b0:4d1:41c0:23ad with SMTP id
 ffacd0b85a97d-4ea7f0a83d9mr3199760f8f.24.1797415788047; Wed, 16 Dec 2026
 02:09:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Wed, 16 Dec 2026 11:09:35 +0100
X-Gm-Features: Aa3M54qRLRaE2EvLLHI7zqoP6ccuxCIRixyoHljQQq7WjtyLo9X3peZw94RHamA
Message-ID: <CAH5fLggYrSxfXnhf18ujjkD+uxZGZUFwkV0pzQ+fdH1J1RX_Sg@mail.gmail.com>
Subject: Re: [PATCH 0/7] rust: drm: add bridge abstractions
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, mripard@kernel.org, 
	luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:44=E2=80=AFAM Albert Esteve <aesteve@redhat.com> =
wrote:
>
> Hi,
>
> This series adds Rust abstractions for DRM bridges, both the consumer
> side (attaching a registered bridge to an encoder chain, reading EDID
> data, filling connector modes) and the producer side (registering a
> bridge driver and its callbacks).
>
> It replaces the panel abstractions series [1]: with every panel now
> embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
> deprecated (see Documentation/gpu/todo.rst), so investing in a separate
> Rust panel API is no longer worthwhile. Thus, the panel series is
> dropped. Panel drivers that need a device-tree handle can use
> bridge::Bridge::from_of_node() once this lands.
>
> Rob Herring's comment in [1] was addressed in patch 1: Rust
> treats struct device_node as opaque from the start, with no safe
> public raw-pointer escape hatch.
>
> Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
> implementation provides, so a bridge cannot advertise an operation
> flag without implementing the corresponding hook. The mandatory
> atomic state hooks are always wired to the C helpers, as
> drm_bridge_attach() invokes them unconditionally through
> drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
> struct drm_atomic_state parameter yet; bridges that need to inspect
> the atomic commit state cannot be implemented until bridge state
> support is added.
>
> Every commit compiles standalone and the KUnit suite in patch 7 runs
> green under tools/testing/kunit/kunit.py.
>
> LLM agents were used for reviews and helped in planning and testing,
> but a big part of the coding was first written manually, based on prior
> panel series.
>
> [1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508=
a31c@redhat.com/
> [2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83af=
b4f1a707@bootlin.com/
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

What is the intended end-user of these abstractions?

Alice
