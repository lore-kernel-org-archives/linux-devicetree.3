Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435821;
	b=mX0GuqwFJfUJSfdBkJ086LreLeXFGPyQ9ebMMIAV86StaW89r7ehefMz71AKoBUqF2qm
	 iFIiYvRJeabLMiUxukMEtCr1ECkdoCZYopdcBhxeRlqajtrQOPARCPYLVASC/GBYW1UYe
	 +tjNLVD2UwiqK+7NDwbc9kTdpQS2ak1dZsH/S1BkJdYULXAXHK0L/QljHdvH8HvhXOswG
	 6vOo0vTiyfSgCTdapD9QJeoIrxNKKX9Po1LL1grT2V275y47OlizatQgbf4EY94lMbe4r
	 DVAoNyCLFLkoqTZBNQNYPFgTyfQYCMZN1EHVKQA1GVrNfM9crQXmzceqAazVV4Tdh2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
	b=Mpu2F+Px06mTxNT8qDCEJiyKwMz92vtNjhQiBTtVqHBJ9l843kXDpz3icbWoPvUq04sh
	 Bu9zKtne9rWrisC+cylZTd8zfC0dDXXWAZYCzGZqV7jr7C4QdYUaEB/h47b/tz2BERtJN
	 H0hOzPsJWbg19cBc5ubkMc2g6LRR2gkjlfraSvdkYG63SUgTczEwX0jxuv23WM1dKKZAx
	 IY70hF4l/A0lDA1bI9FAOPYHi2vTWPiDRREnyyrrJ3h9sFbiRJxmBj3lclizJ/qOMRqRg
	 5H9pGiN0AF424Pq+3TlGk5118V3VByfbU1GPvZxshLMPOqdlcChXTe8eccoAZoJ6qdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32801606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32801606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c00c727a26so180756e87.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435819; cv=none;
        d=google.com; s=arc-20260327;
        b=oudeMZfFctJxQMh0HAl4/cnpHDlNjaTlX11gWJ5hpJuFQtKlgnqwV0UVWQHESxg16J
         lvlDp+zQjLhs3sYH3SH/nuT8vjuY4Mc31JqPEGmh/6CLzWm99a7gKjdAj0Bg8xUCyXtk
         PAubT6q0nXAVkE+wEkpOzmHR7LNNvvnpkufrGwSM24O6rf/Mwjf7lBnLgeqVc+AjJB58
         hWu9t3EabuPAPlj/+/taren7UkS8Kw91FNWLq4MraqiOl4Tl6zUPzFYR2U3xhbe9URBk
         /xCaHlJZeXLTvk3SzrrbOSSP4FZXNddb+TX+ASgRCnpzjFlYR8eq08ar4tszIFfF0Y9q
         YMjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        fh=K5tqLiBExkRi6ECSv09065q7Gj8RhgCcnnmfeJTyKB8=;
        b=FdW45MAcglIFXjWPL4U3wsh/fJsfB+q3blJ2IRzA4lQXsB8+/bsGbZm7QxxNfWZSm8
         uYGLjG1TC83l2ujOnDBEYgRAlYkvYzBk6oIi8MaNUUzsf2hEUFOzMPduLwWKFLFV3A8R
         fqERHTQgq2HlyJIrEPdWbrfVf82DUwnpsmzqsFsrjadDIbE7sgpaMrS9UXiDJkPG1EUa
         du8pZnYK1624Y3LzTvpdWy8SFis0m6sGbxfi/kYjRwrYF5A3J3PwuaWN676IQ/GtXihr
         B9We+k/XpHK+vkeH6MpYTyc7KqKz6DNeUAGLhfEYz37L0lu+3pHYWT8TsfEnaUDKOdJv
         eQlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435819; x=1798040619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=tUa69mFZzev9qxHLjLWyBrF099WhGHOcibzm+4J8mLSVFYLxDcXBMn7pFtdwK4UKSc
         /U5Y+y2vrdLt6JmQKp/bzPBQUyl84A3l9aS62ZyO6/HqAJO69GZuc0vuWVLh/VIBluVZ
         eXcGRvcuuRHJGVTwu6GAJfXPhGqE8tN5MKLN5eGw2/Sjl24UfUJUVQF0mMXi9ioMRTST
         mYlMSAS4D1xVPH0/Yqe3UdCi95NucgvXOn876O7D8WX6Y6uPqI3n/AqP7D/roy44q1Kk
         ang107t9MSIVzYCl9nyl/BypKsXcVOCE6ae3urFaIUAX1rKWojNsZYUioJNgWqc6U+nB
         WqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435819; x=1798040619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=bfcJHO54WzBtIyI+vGuqvZg/ovrUP/Lptu+Q1NH30FoCDaLHlkpCCl0KJ6Mz9Gf+Y1
         fBoQlli99b43689aprBCF3VdN4QCV1Ifo3Vx19s1t/3hNzEl2Kl8uD4lJE7tjoej3UfE
         ZmzZSa4EytPbhDtZlWFHodiPxyyVcDglf3giWzkbdfSqFHqCRiy6Xjtg2O7fUI12Xgdg
         CodgnKuNHZV1DXh/9KCThwRNOwwWLmiWlAJTBsgDRePLwxpy3pycMntj81H/TeFM0iHj
         C3Dcmn6K/68pgplH8q1fzssBP6Poxja8iQDTNsvzqFV0ivECbfZ1QGLIjzXBff5fGaZ4
         rsTw==
X-Forwarded-Encrypted: i=1; AL+hErHeCO3jCwShId4CvYDRHoXLj6OgbnMEJa/udcm5ePxxMjYEi1U1Ni0mPMigwyNc0o1/CHKwMlw0UU+C@vger.kernel.org
X-Gm-Message-State: AB4q+uEd9Bq2xmQWvKQTM5VhARUtbLtuAENgEa1nOZmXykT+BtmNsxP8
	a+sgd+b1jDUOEL/bJvFCpcQG9k5xwYHBBt9Sirqcckymx6U/mfeKS+pH8y3BijRN7vyjBs4OCDv
	Tz3/ht56D7zALvq+wDln3/Rm7s2CvN4w=
X-Gm-Gg: AZFdTZeroqJEu5jVZ2NA/sz6A6FoPEQ4QGjXqo3agBIOVLUe2NCAH/Z1ikPXer35B4a
	Ctn4OTW/QNAWgfrMjgfDUm4rOtAhHUnqo8POy3HpHByojUIC/BMaFbOE8wg0hj22QULZFLQcbYd
	evi9PXIc2qB6FPRqsNE1yRhFlx6lj2uR+3fcUZenCzWugTSCx2XIMRMKx1leUTzDlYjHnE4c/Kf
	wxoh7pQKw+BGC0ng7QIx1ZLsdK+YbCXEK7tWmfUP7xh5n0BwejR6HXbwrJcKATMJ7ghQx0IIA/f
	PUSuLRcApDsMnCVaNiQYSPRhIawc0bea/rmTnIP65EihWbxsD5e+m4q6sR831zE41ZWDRxGLdrS
	t65qh/BGOX8E6IUDaGhO/JQ7WevFjr/lUIzfVdy+SfUsb9w2K4t+7QN2dklGLjCI7LCbF6NRJno
	+GPX76B/e5TxMw2aZSAG1geYRpr4cXvNcGO1aNrC7oNcVo53J1SpViA+fyXqZ/kOvrhRez+er7J
	+uCvKH0iHCNOk/osYVBips5il9FS1XV7a52gMPqMpVPGGGvqkdP8OesFOKsfuI4UmPoxoWgQH5K
	AbIAKwWb63NH8/i9AA==
X-Received: by 2002:a05:6512:10cf:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c54bee148amr1121892e87.3.1797435819122; Wed, 16 Dec 2026
 07:43:39 -0800 (PST)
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
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com> <ayJVeOpTX4WHNHdR@houat>
In-Reply-To: <ayJVeOpTX4WHNHdR@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 16:43:25 +0100
X-Gm-Features: Aa3M54rFxdyWy5RrlbM3HSHqwoBC8Fg8fEVSjXz61lKPjqlFLrBYGymz9Gq9Buk
Message-ID: <CANiq72nAY5z=SJTVr3YQo_kxkV+Okrj7JVNE0hidBrjn9hENaA@mail.gmail.com>
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
To: Maxime Ripard <mripard@kernel.org>
Cc: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:17=E2=80=AFAM Maxime Ripard <mripard@kernel.org>=
 wrote:
>
> I'm a bit uneasy with duplicating these two enums. It's not a big deal
> because both are uapis and won't change, but they might be extended in
> the C code, and we forget to update them in Rust.
>
> Is it something bindgen can deal with?

The duplication is bad, yeah. We have been thinking about this for a
while (and better Rust <-> C `enum`s in general, including
auto-generating the fallible/panicking/unchecked conversions):

  https://rust-for-linux.zulipchat.com/#narrow/channel/288089-General/topic=
/Enum.20handling/near/392620696
  https://github.com/rust-lang/rust-bindgen/issues/2646

It will still take time, since it even it if lands, we need to wait
for the minimum version to get into Debian Stable.

Meanwhile, I had a workaround on the kernel side that catches new
variants at build time which we could revive, but it requires a second
`bindgen` pass which isn't great:

  https://lore.kernel.org/rust-for-linux/CANiq72mgeVrcGcHXo1xjaRL1ix3vUsGbt=
k179kpyJ6GAe9MMVg@mail.gmail.com/

We would need an actual C `enum` for that, though, i.e. not `#define`s.

In any case, I would use the constants from `bindings` here instead of
the literals.

Cheers,
Miguel
