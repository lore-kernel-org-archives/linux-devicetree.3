Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941256;
	b=MxcDaGaOEPhbnzm071oCiFCXQHsBc2bL7TKRPllNW6PzYIthuGW3sBfjYST2rU4AZSWb
	 YBYrtJDmF11albKuve770cHMvDzwNVLGDHdJMoi8E8hs7wTihRVxIBcgaS+utjzi47EZl
	 9KAHraGeTM1ILj/Gvb1UjlCbC4lcobBLu0aXFRlvwcqnj7jxgHKuGGFRAIp9PiCtzpiEJ
	 BsEGP6OFpztJ8WQBHo9gCYmSdcz7EMeocJLTxd/FCLlHEghSpaooIJG6rL9ZwtZtV6xo7
	 tcBG8JBUpPHe8qLeXAbMXHxswlHUQhPO+z/jz22A27up7widNQT3vd3h2c7RYlwzM0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
	b=qz/gTSc+Woi2s2IGiMfS9xPsBIGky8s1fq+SfA0hxgIxQyEdpOXg2lm9kPsG+YOcGG3A
	 33oMDyJK7nU2dYnx1yMYHyIINrOBhhqQGtsNjtJI+Vz9TTw3ZeOp9w8JuOlu+PxVz9jbl
	 QLfpe6A47DUJ52w6LV+r33yUVXMVu9fZo1eS17cm8aK6mQ+BPySWx07ckG7qlY7Tca+S6
	 g8jz9dVcfdalYtGbQRg1g9L6hTJEJdJA+ykYilf8VzkYxVC7t/pJZ3b1FQLj6wrw2JGri
	 Eq04d9YQXRQbL1e8GqvFF0mJ7JlEo/LflW7zXKcVUNkNli23cjFRywavfnH+YM1Yt5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94722606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94722606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDc02ifs
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so554912f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:07:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941254; cv=none;
        d=google.com; s=arc-20260327;
        b=YJC2Hl0mTHEO7hMTB61CMx8QjkvRCJuY7T+AjxHbGZMXjKIkGIpFm+cOe3ytxxG97w
         58tRpd2LSn4HN9qU/PTW6c3+4UhcbdiXfA27vkxnjluA6jvb7EWNq4jnFGiVLfuvfwo+
         XR7V+RM8aRvE+0l+RiNb1sE3UaV2zWHLo126Jn8ioRoOJknIsfub4758IFp0PkYghWmP
         vQ2FHGi59rwKYz9ae94hw3Y9rjmidCCeKEiL7nWet+DL8u3a1H9fr/3Q14rhku06xJuE
         HJUqfOVOmvmxnjTc54SxgwT0liUEOKqGJHrEMXHWzMwtiRixfk45Ax1MS1xcDGZ/gd5+
         jhwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        fh=nRAjsPsTcacCu2TgAj/jpbQXPXPEgEOoQ7vgsfIUgpI=;
        b=ckr+f7MUaHPIJQC2B4BBIsZK4unVENpnky0Rt2bFXlvX5OSziG0j6bKdEoIznp4dNj
         4S9yX6y0KwvKCGct+jZXqBMqSWt3fbAn6+l74WWYzzmSte0USdzRj3XI4UAtDJj1963/
         sfBARoPuMxZvOxm4O/vcBRj3Z1m2JQDJW1H+wWHhro6FpiD+ATIHSl02pVRQyMAlYCNT
         TSONUyHuNrV6t0aQhSKymo3k5we1lVgI+O5jfE+Ibu8+kpou34y4T0tdlcEacAmXT5N3
         9xy6yzBY8F6seLeBAQgeqJk/ymDNKPYw8R2ZKsEbNqBCTiz2DaYkYhSCSGxe0JBWBSrs
         PgnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941254; x=1798546054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=ZDc02ifs3MxuqIVhyKC0/hO+jKXchueS3DYoymphoR8nyZ6Bi3F/7kE3+tP11Wbvdk
         FVd+tSsXDcBEoO1QkL5/DbKRJuW5hASVgyG7W2gZsxhVrHNg+I1eUZlm8q9h+O/f9yQh
         vLs5lwOoynYOcefKJEkyBM1/2lek9AapsGfv/Nn3OdeaaczT556bzPzwR7g55Adu/NJQ
         T2RNElWae4WYWgtNYi+X6VhDyUgLbKUCXpqZxXv2oghox330FAB+Kgdji9pm9iY0DQAS
         qju33AFSvVZRfJTFsQ5jbsCZIKQUG78btnEfR+5+O9oZ9E7guO/pWCxLUnLtgjU6YbJo
         aAvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941254; x=1798546054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8+cxq42VPQ5lR98upwF2fdOnDcY2TqU4ZPH+757lvo=;
        b=bEIFADZO++gzGoJPM0rURAEzLH7OUciLTpxgJSW/9m6Onbo+Ikaqmqns0LwB4WewhU
         H1cksycrr14QmxtyPOdED3YITS+y0tMIQd7Q/CIdftA9DT701MQuIh4W0t4dmDmhkXRe
         aaOQrZ4P6oh5jvRUJdL78vJbIc454FpxMLh7ZO8hkD7X3AjeJ4/nxE6FevhkpzhB9w0x
         mlghuxUfsqS30lItl4cTBgTwpdwoKfV9lH/g921aUSpwgXplzBXfNWJE9Vnj2cT7qfoz
         Bs10e4Ux077KNADBP0aKgTXf+ourUWWm2h+F0m+NWjhra9TCb3G97CwiiiYyPJJ3rXHu
         Ab+w==
X-Forwarded-Encrypted: i=1; AL+hErFoKD2+7yGO5kriBaDFFn4uoIebmyYKBp1WNZVYMHKuJRU5TrmZueN/nTHdRofDpHDj6n43YB6tJygl@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ7nmwKhpkLHE2b5FhKI2WBVekndd8ttXj7QqMeRs0EGjIDotC
	YgzjjjydtRUiB5rtqy7L4yqbZPWOZs/oLX0zLqw7Mf3XM2CRz/GLjb7t6WW8FfB9oO9nf7a6FLL
	ISjxSh6kKo80Q7pa12pkmtvRot2/qfOs=
X-Gm-Gg: AZFdTZdEevIXi2n/lMQnH9VyrCxFGgKbraralQK056fB06TEFCBrsk4ybryLWQHFBxA
	+qTqKt4vc98GQD/0BcwgRnRmFP+7IrQvbCK46jnQuGsF7PZdD3KyPLdwNgIfHjFUzkf4JsMpia6
	SNjmyKvVGBaOVSQny/UIulL1IcxflRxcuxD3ZUQrc5HOz1QDHbBw8tI4I6feeI1IiqUSsz5CJHv
	JRJTfd5NTQg5GMOSQW9G0qnChmE0JfonzZ2zoAEEQNcZsGqGzTeGHYmGkP43fs5TAMlblBpQ5et
	rvArqEXbslQXZtWtH2+cQOIJgbz4vzSfY5krJ52PKruhcS63snwMMVPMfJbTiGVyGs0jwW7wzNy
	EWMuyGVjaV97ou5ZzMGl73BIhw/iLmLAlPA2wciA/MQpZzTbdPiKgsuQdvJbqaFPuSB6L5uJtSi
	T4rJUaG4uCu4+v3K++hUlDB4P4SFfJyalWbA3iAqfedZzT3KAmabCODEQ7J/k/CjjfkAwnweyRJ
	JZLd29cNg==
X-Received: by 2002:a5d:6f0d:0:b0:4ef:8e1d:4cec with SMTP id
 ffacd0b85a97d-4f00e1d9389mr2699166f8f.54.1797941253812; Tue, 22 Dec 2026
 04:07:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 12:07:07 +0000
X-Gm-Features: Aa3M54rnEZiTiIPeCjf434EA48NmQrUJY2PwZgibMMOFzP9JRfkR5vO4SM7fmlw
Message-ID: <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Diogo,

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CRU IP found in Renesas RZ/G3L SoC.
>
> The CRU block found on the Renesas RZ/G3L is compatible with the one foun=
d
> on the RZ/G3E.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..8ad70cceb261 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -24,6 +24,9 @@ properties:
>                - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
> +      - items:
> +          - const: renesas,r9a08g046-cru    # RZ/G3L
> +          - const: renesas,r9a09g047-cru
On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not
present in G3E. This is fine as long as that is handled appropriately.

Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar


>        - const: renesas,r9a09g047-cru        # RZ/G3E
>
>    reg:
>
> --
> 2.56.1
>
>
