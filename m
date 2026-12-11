Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993918;
	b=n4A46xxRoQ/uY+Vakn8ItucB698h4SsAWqf2b2/+LDBYrJRcLlDnTjkBcEDsZ4D/RSeu
	 CHbNevqAHOoQYWEBWOPTa4e7dumpkWwK9qBdgCMjYcUTuZofIIxLezXZERopBiTeYddLR
	 vqVnIbQA+XKfmVmmHyXD+Z77R226CrGGKlJYj7mS4xyPvfvU9ROHfznm6Rjmcr5GoOHrh
	 Q9FLob0mkvWoapd3cecEyMH8ejxg+4L2KiF02HDnDYdfuBhGg9lwZMKXQRiK04/n7mVxO
	 4H5CLhZ5h99desSGsFRELKP81n1fpx/tirkjhSW+qdStkQTuywg8kq4IplRAiRHvMCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
	b=NJwdWY0//lCsHvCg0tFCi4/MxdpNdo/t/a6A7zLXHUfqG1nBnE+4n3NjXywP0NlsX54K
	 Qjp3nLOBUrdhHB8ZzMh3wH/AY5b9J5peQUg/iw6EiPyKHeRHHrbiJM0+eyfEcTNdAUqGL
	 qpum/F0Ttox99Jac9K1TeJ2/XGFWRdRE5giLkqEGnVvJc64HCTabbpv9s79nagYmUzYjr
	 t7Y7Ncucrui7qI25Fg6dT7C9Alapw/gpq3m5pDPWKV49CSuJCz3+BaZSS6XxkJMWperAg
	 5L+IkLhbp2TTNINgRdGGg5CNDwm3L+X8nNdPThBFBaDHKDMBPd1sYmLpw0h0m6/nzZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78629606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78629606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNou0plG
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3ab888421so86585e87.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993917; cv=none;
        d=google.com; s=arc-20260327;
        b=CGlAkbJjwN+6f9iGQCDsy44F5YtNhanOLJgU5G7RjDU68q7Utg0s5WUuuVoFHfyvRq
         i1F0VFEOsK5m3tdfT0wZr8JNZY02t0feQ6GPtaUhJ0eaq4er4YyDxAfP2C4YVOhMQYDC
         RWEINy2u8Qts8MWC2/wtNdgi6wrrDWvXzDqT9E988VjruChWwZVIIslqL1xLEBeDHPS5
         nXg412aBg6i0/aX45nNE3GAbubRfqDuWN51tJ+1RbONy6K6XwKaw6n7XYsstPtKX/LCj
         tIn1MJhsSXka+Vjq/BA7m+f3RezE3MXPKbCGWKi+QCE54zxh0PPEg1A15ifncjTaUkBi
         /hJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        fh=oAlRFQLLRT3v4wO1Rs/pl1mlqJNIj/LJek96e6FZVv8=;
        b=U4qdhacJe+q1ynupnZVRlU+r0B/U98HryrYD6FSryI5vGQHKRWPK9C0j4E/r9WtwWe
         EmvIds+89LxiKkKk9EVZ+ysf7xJ+5PlDxqOLT6jrwixyvwOIVPSusiIFxenWyww6TK+l
         3Ij1eqXYbV0Fj2N4OV3y81hDX+38OTSereQ3NPnhKcHcZI6rUciMSrmEYG+2Cj7OiVr7
         8YoFeiMQ3b/395/5tfhmM4zvLcsLm1DdhmjTW0uyTms7nNw0/2h/DSKuJO/feF35IvQl
         wMpu9M9698tnzxRl1+ATDcpfJNW6ez+nZxmrwjsWtnZfLcJ/LCBwvbGsXQp5SdMNJ9kn
         iDmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=wNou0plG0Qagxa2CytRFN4otgOjEXP59hnNFxnxv1EA+0s1Vy0hfaD0YxR64lLRfad
         fcJ8c2H9JRBPqn4Z9n7Ln6qpo4WBsEM6PXBwTLCkNCHocjvw8aZAKVP7IoELXMaWdog/
         uhkFjzXgdVhSs5HjpGMxhbohklkjP/g9HNhf+f6PAz9iDAoGUeHKKKAVh+00VmNRhXCK
         7yIbjtYPW735KfkvQF6O6eObENrG1Xk3GZ39ZU1RdkxFlZIWV0/wgDOebqORrZj7F8aK
         mF4ezO1F7hmAKmbIBkulUDW1rLISboHUFW01L84xOMRrq++kBpqizrYCUOgMIiZmW9hU
         mpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NE9GdLRhRfhkmpMP7RCBsgI7V0Bv4DBWK11qUnshdg=;
        b=cP6J62vjJWdriX9dkURCL+FLJj2gJZoFDkhSvLss8xwir0Lir+k+8NDiKJYorbrkUw
         J/yLR/1XY+IAJv1sY7qDrtA/OwLSSQQAjtVrl3jEAzc8LIcsN1cSB2zWRy9qkB9PZGMk
         MdNcSo4vMeuaH72VCwuBsHl0sQAs8/06eBpmITZlFJGB6Lo5qu8dysjA0Z/S8lHXKN5o
         YPmFGmXzJxFtygaAxteztdlOpxdI7wvHyGyt6ovwYgH7ebXtFJUyh/g/Vkpt/swM1VfS
         NjpPx3uhE7h0aVCkhiyIt+rafURMPL8s8X7o626hCF2gncz08xJEvBoBwhnRoLXwgU4Q
         adpg==
X-Forwarded-Encrypted: i=1; AL+hErG2IvtnTrDO7pn0gAgHiFnDa5VUTdB0dEvP90T1tCG61Z7vZNQnN2Y0vEtPfKG+THWJrZg2tNQv9lUG@vger.kernel.org
X-Gm-Message-State: AB4q+uEgd1BRMlGt5rjeNut9+kcZQEX/jTS0/og0kA/LCOzBb2Y3zfBW
	LSsLPBFzhcJrNq980QnIjdmJtit5I7JuOY6BmjNXIqo3TUfsIbXJlhpGG5efmuLicdTRLWveBuz
	RPkU+zFuVC3vYHPFcPNNt0WDlew1g/Ts=
X-Gm-Gg: AZFdTZfnzLu18VKUY8OBfmvnfMG74FyzB2Gr417TnrXgg0wpDDd9wPBMjte6fy+Q74b
	iqZHWBJsge5ztTPSYdpjHtjHHSREte9u9WAj7k4dH0uQ2ErkctL5WsVt/Jx9DvSBM3YOapQhrk9
	phYRaTOHHhZD+mlcCdQ9tZ7I/jL4rr73bDvBHVqDS8Z72VPyZNrVQDXRYW27tpfuZD/xW5UcHOY
	0y4bzy9r4JX7Wv3Y2FRNJ2hXhN+DtXOOU70s0c145yu/wvsHH09+jg1EN+i8/G+Pa9dHJrKzY12
	70yffouxbbiUR3wPfE/FrzoYTRYQEKy0m8smd/aOqtJL3XnKoLGxLE/HB/kJtNar+p41hfBOdVt
	yIrb4qKEwDPBy7kFlz9ln5lo4q5MFguI7Q+t5P7keDnkV0q1/ejErNs2M0hbSK45sOlWy1v3aPx
	xRSfVtmpCzZ8ik8BF2LeaTPffKYbDZ4lunbWSr5CFr8jZQ7jGSCXFc9KirvUW7R0w2CE1hSLWlY
	PrG/sgC31m4jt+c5G5S5+CD1tc4Y2zskSoK3S5qV0+F+MUPHyMW5G491ftRh1cLcATw6XZ/
X-Received: by 2002:a05:6512:ba3:b0:5c3:9015:772f with SMTP id
 2adb3069b0e04-5c5054911e5mr740118e87.1.1796993916567; Fri, 11 Dec 2026
 04:58:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260828122444.475-1-nils.lehnen@proton.me>
In-Reply-To: <20260828122444.475-1-nils.lehnen@proton.me>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:58:25 +0100
X-Gm-Features: Aa3M54pnwVAPPakow2V-ciuD9B31DNaVgY5ud0e9Nl9Fh-QwihQ_larY-ZtztQ8
Message-ID: <CANiq72krV5wNHFjDwmzMGVLM7pkMYn6SoNjDfi_u=xqayz2iCw@mail.gmail.com>
Subject: Re: [PATCH] rust: of: replace `core::mem::zeroed` with `pin_init::zeroed`
To: Nils Lehnen <nils.lehnen@proton.me>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Gary Guo <gary@garyguo.net>, Boqun Feng <boqun@kernel.org>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	Moritz Zielke <moritz.zielke@gmail.com>, devicetree@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 28, 2026 at 2:25=E2=80=AFPM Nils Lehnen <nils.lehnen@proton.me>=
 wrote:
>
> From: Benno Lossin <lossin@kernel.org>
>
> All types in `bindings` implement `Zeroable` if they can, so use
> `pin_init::zeroed` instead of relying on `unsafe` code.
>
> If this ends up not compiling in the future, something in bindgen or on
> the C side changed and is most likely incorrect.
>
> Link: https://patch.msgid.link/20250814093046.2071971-7-lossin@kernel.org
> Link: https://github.com/Rust-for-Linux/linux/issues/1189
> Signed-off-by: Benno Lossin <lossin@kernel.org>
> Signed-off-by: Nils Lehnen <nils.lehnen@proton.me>

Applied to `rust-next` -- thanks!

(I didn't hear anything, and it is fairly trivial, so I have picked
it. Please shout if you disagree.)

Cheers,
Miguel
