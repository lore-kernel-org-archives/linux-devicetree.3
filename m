Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798562082;
	b=q6mHG466B9wDxzT4DMmhE4FJI5B2GonQVNrOattWD1AwAT7lvxiNOXIWdqpsys/utyPg
	 BKn2lTdU8stUqETZ5Gc3uBJOOFBggJ6atKheyZEUXb84FmzksVuE7l/9sCf1MUehKyx6x
	 Nh1dmBAWhWrUQ2YepxWzp49E3No0q8Pbv2UY6Fm/irEehZ25I/LkCGcAdXLjj/Iu/D18l
	 FzSU1/RN9C62fFepClDoqNAFZipDp4ylmQ/+p966BZ3Jur8aVqKia0tuaHps7NOj0iQ95
	 TgE8UlnAGjwFKCUahWH/xAu4IcuLAGSj7B5LDiS6u/TIwHKibXHPvR1HZpPq4JMcPCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
	b=p7FJqL+TkDuI6e7nKI3q/yKxKlwkGwMULWujYZOCysM7WjQQ7wFGH8Q5K7YksaBy/yAK
	 +RegN3NDjbSJPBu8/bYLdmLG9bl2uPhYB0cA3y0yLyDL7cBGl9TECz95q4QiGamfoRi2O
	 HGhNgfHUtUi4ulGR4DGx+btePu+OaKNeov7bM+s20L2PcyFiJKaCYSqej8gEb3NciQsT4
	 wd+wLNNuBznXLNKywwXWVd/g9AP1/SMhdDU5lMyWegXVbDAA9WkaoHH2Ye2yCgaQ7muPk
	 XFT9SgAIWJUaEbzHragRRrayGCxiyHqfqtdKD8eGPVh2NiJ1X349tS4FKq8bdMmKT0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=gaarai.com;
	spf=none smtp.mailfrom=gaarai.com;
	dkim=pass header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q7mRBY0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B594C606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B594C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gaarai.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=gaarai.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q7mRBY0o
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95270c9b52eso707108985a.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562080; cv=none;
        d=google.com; s=arc-20260327;
        b=bL0z9twN/dGMUQStdNnYLdVI0WUYmCOPIrpKt9JRgEB1ZNq4c4tEc7SyUlW70N0mFF
         8PZQSIGsXvK4pPESrzBmesJ0ixaeU/v9qj71k9t6mJr4xvxBksCoIXfQtJ801l4Yk0fA
         UcD60d3gXuSJsFEqVLjxuelrdDMw9ce6i4UPogVP/KGgKMallA+eRl2+diheDyexZ8T1
         BdMs5kc6YifaJRW6rsexflAV4HhT5gznir7XpWatDgdewLT8Xpf2bvlFWNKnSoe9i6tr
         zofccZNx+mXXYXL2R8iSQDMbBn6U+z10l4AsuSKTV5AVea7bptJyKAGhiwYFABciyBdW
         ouFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        fh=0ra0ujiMLj05mhHngjhMRJkM7+L3lFxbRJsE3VGwOQk=;
        b=XoyuGBVXIMk7/NQ4wN2lMEuCucIEcpR1QjI7YCEunAY4y60IPPgELdMnh8gfuy6FqO
         lKnfi3EdTD3YmthX2OROGXy/R8YIDtts02iA+Z9qSwP2moU7svlA1iPeoko7zh2HiKQy
         Ro+tzG24hNOavDQy5QQZpg9lhgkrHbKfvf0/VYZ0oeMruFVJ9t9lZ064oYj4v+UnO2bE
         C80+RfDmE2sTM7LV+C50ngTEdxsLohq1YKNGy6Z9yq0eMnBCxkS8RR0osKplp66yEJSi
         CXtlstDSm6yFdyGQjYVpqo1JpDuPrF2te2aZpi02f3fEkcfY6ASNhfd9KOS6JYNLf/x1
         TW+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562080; x=1799166880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=Q7mRBY0osysNBWeNdtolOGwgTSnODR7HKx0TNCQuAmyEx9y4OSlHD6f5kQjE8fgPRl
         KVGXev9DK7/RV5jmz07FhxO9oVkn9rbJAl8PKBy4c3A1U2hFx72NMBx5HDLZuYqlXyiq
         fTkc3ZuCdvejwL+bBvqZoMoeGubbAyJxNP2hdE9Wph113kZm0yQ04rbmQYR6UR9GiqQf
         OH8QbHTxY+3OVVHhF16HHHRtVWvtEoWxUprIeuJeatSe2WoaL6cgXCI/vdGExo5DbLkg
         jaqrQtlXjpQxaIQdxGRcyy/wFvjNDwbIl4VICxlyb8TbAZ/bJ0tP0G6/cYVUYn4UHgZl
         8PjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdZTmslhPq7OeZKxTfecjGEFAz63lRmLnKDF7XPrUQE=;
        b=ELA4zYVzhy3szn0odRt90Txjn+MVR106qZLdIS2PoYMsLpQt9UrlZitxCS3X7iTt+q
         F+H4WSC0UYSnCweFz8xq1SgnzMSre7hw9IZ4N8BG/LB29E2vgBAWbfSVvJ8JgFp3HE5Z
         GwIgrI5XsP0rGYYS+7hnIaxyCm5cxNiAqBbalosxZW5XFNMfi8vVH8/jlXX1QiWGU9dp
         pPzx7YddEX/2sVY9ZGxzxqfrRW+lOphff1gd1XBVih4d62sCGk3WEkzuoTLbjE6ZNuD/
         NziLZFij1zHgCVd4xF5psr1P1loHeesNQKQ2TlmP5nAqf+e3yNyFcz95gn1bWYf1FHF8
         cJfA==
X-Forwarded-Encrypted: i=1; AL+hErFPwcQNhT81btS3ZJFuS/FhxH097NrnDuaFAntQo678aIlsZVXTWcwGfrNmEW25I6k9oCv03cZrFFZL@vger.kernel.org
X-Gm-Message-State: AB4q+uHgNjdvH2pappgV6Nv3ZrUeoN+i3GH7pdV+LGmXDaVUE1l9NQxO
	o9HLJrJOBgtr6Wrxpf3tvGOS9PefjbtsDwT6hsC33/+DSEB8hiTk+QwtmEbX8+9a1N74NesGFE2
	90u33NgxbLxeFNOoue+Nyvo02LcynEYKQL7omqnht
X-Gm-Gg: AZFdTZc5hama5XAVDF4VL58Hm3xFGoIpAyg0ezvBok419J/tabeW2nvHg50khoU/xXY
	bzVUh9dlRI1YBntUuIrfqXcZK9i0gms49fhAm/FzXvfcFfuadhoGooIPtjYbFkgd/nZPY6ESYkB
	lw5R9d6YXIBw8v2jz3WKX2iMcfIVPan8Ikvi18ILWnbDu3/joWDQ2jAh0uCAvHYRfoKs48msjCk
	69/+H8QqjclTl6Cf1GggsP18oQALrBRZbxOSOTvpOiXZNyAFsd9slKPBgoOP4MvS18+Do2sbvFj
	CHbaXZkjt+HZ+p0QlVxVA5QTj+mAptHMfYC401mP5TJm9hVa6qgWpHttDg6xo3Rh4IRqTdF4MOI
	jUAwaxxADV8Xeu7nnzwLP9KsSKcxGAHcw7LAsuyH03P+lKQ+fqR72e+9UtFS5t43CtmUAg6Makn
	WP+YJElIZtjz6vRrah
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id
 af79cd13be357-9562ad92145mr4149950985a.40.1798562080518; Tue, 29 Dec 2026
 08:34:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com> <179846220666.103090.17846600133109144060.b4-reply@b4>
In-Reply-To: <179846220666.103090.17846600133109144060.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:34:29 -0600
X-Gm-Features: Aa3M54q_XD-8LagyzlVVSebD7voANP2RbTLzttNM-awNrUNgd1P0C_U9MN482s0
Message-ID: <CALNFm-ACK3HwygiO4Q_9nFTZ9tFQbWUUo8ydYdwNDX-MLVuF7A@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
> This does not belong to commit msg, but changelog.

Thanks, will move it below the --- line in v2.

Chris
