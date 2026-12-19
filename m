Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797654630;
	b=FVJpJJQRXiJnPVHZqdo1f68T3zKg/ZvEO6NGMpgaulbP4WB6vc5ITggGtOqlBrelqfWB
	 aYddHCJwjfIIyy9kIPUwG1vhb09YolsTu/NZWZ8nOQf1tjhWmjX9yGrJUxw5MeAkwEDz0
	 N6D0na2ikxhIqWtbXsyXuFsuNIHFu6kWnrPfsoeBlwOVPJp0GKBcU3d2NnZDvC9rDeD+1
	 1iV6MRXdguEaZZiQUI6ngwxbX//oRXgmkYyTYFI+PXktSXXxScvrpI8WjPfCPc0fdmTmN
	 u3oYDQjmQ4L0bz8OCvxfTC7zfETVM5oEOszjvVLTJ3mbl4ysv8Vx8CJLIar8AWDPx/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
	b=tBT7PZA2OIkCVilUcPO50HNqxcRxKl1l6qmCtYbkk4w+GNPOcpjBeH9JfLA62Y8jEIKM
	 GnD9vXE/pHgU8aSHOo9CUaOknuu7CvSfwr9BZ1KYE8JKH0ThqNQUNe9HHBJsHRGUhnyki
	 RRnpkGLj7wQ51Gi0ABS2aicunIPGr0BJLKqalIGN9D2+QG0aeyGYR24p/h14tqCkeCn8x
	 68mv52AubhWMvtsZydwN+WDIO7Anv67fKmRzuDjh7og/Qi45MuZkeN7oh0Bg1wAG5GgLm
	 JNpSUE3FvfXztXDdYFaq8zAJJEtnHZ9Qj66H35JgPl+0Wg42bwQuLPhDlqoaltSvyqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZqLq6sn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580AE606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZqLq6sn
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bcc2169730so16026501fa.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:30:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654628; cv=none;
        d=google.com; s=arc-20260327;
        b=SJYw5B5YMYHSMopMKN5QsJL/DkJJ5Paf3dAS4Kmoud8oPU5Ei4JXdReGrWWt9tyA1S
         7AxfCnvbYJ9KH2Bq7vHheboFRnGYBffM5QxjYFFohCSiz0lyYqxNLYfcgf6Q3m7hylvq
         6JBuDcJGfOGgQ3rW5ztoiwyh18wQw5U9G3n8iE+rTv1W31j16RSkA+rcBzq//96Bm7g7
         uPYVMK6mlCj61mtq15k5xZjlmQgWVLtIeYJOdNtFLM1FjwjWA+zzgbWqDXDzaUV4dCpO
         RBJ61swgO4A6Wxly7UH5CCK6I+nhZY1RHDi+Q2o9VW9oeKooiGXxWSVxZ4ZV7yvlFokS
         mKPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        fh=3fKGWPIPkhx2P9b01JKDapz4xc5nVK30gChIjatsLGM=;
        b=k3hGJBFNI7cqbf4NBQwKfCoAhTu9vxQvtxOwEtnJFpuke8k2LUO30Y044jwlIevFwI
         EWMbO+ROXOWuYcGYQ9thVfW5DmQOqf7cd7YZfoHdNlQVzIzp3KTUrmGedgLIhSds3Bee
         F2S1NnHCzQqaK+Xih2nzM0E93ezq47iqDQXR8/wVyyVaqrpOZv2GzBgw66FU6VrQgWlp
         hLPDYe/CCc9Y7TXSbfhPSbPBbaFyzWdAeMt8kTpB+cdSOZZyhEMVnciDNFrQdh+2ejd5
         iWoWrdQKErNJ0l5dO7QaZBxfp4jcxmCszlLsI4blF4KsxmVliW8MSRVm3cTxSOZjoxx2
         /nbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654628; x=1798259428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        b=OZqLq6snTsz6HJ/NlSdJVfnlol1BtWh7hyuwh0pj3iTjLqyi9kUQmo2gq6k0AIp814
         l3rulVav0+/V1l2zNNotvRiINjSi+7jFlF0sJT0FLKa9xknQTSzh2fDc0xO/58fIHt6x
         6RNjEJHziZJ3wuEqnoW3jdvNGAqJxYc6KyRrt8beZ/sZm4HAvYMyqIt+uM8Zwg1VcA4c
         mxooYQFeadCsRKLIbemO7Ts9zJIMhH8ARGmYCAZsizgKLr2VP0cSoNxisyEoyEowMTaO
         6IKAmtF/YQ6+yhOjRx80l9qf4ovbLNNlmgm8WOl69qBlUlDLNsZxWY9hEjqTuB4OFPi6
         vtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654628; x=1798259428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
        b=yQzgpzoMt6OEl7Kw3bfpCfDJhVq1NU8eGAmuXDRyyX1C3/zO6kUzoFUz2PkfoXZfXR
         jbvVFZ0a5UHMA352P833IYHvrg0OB7cPiMgLdx2MiqEQRuz0gBrVLHkE0pMmpR0Si977
         kN4DQWC1qc20GGZLkU34uj49f0c0n9mo3ZorXp4/veXoErAweAj5jxUsiQ1cA+KmLIsV
         yYpx59hNGRe5fBCGGQMX5lUnGeZ7Utw3eaxY1iVRJUgOqM7zp5kHDOmzdwMfh1yyhBUt
         l+YuvUJayMts25iv70VeOLy4U7CIoF8o7pPrM6SlcAYSwhLj4MY0p+oyM/erHqsfiihm
         cS7g==
X-Forwarded-Encrypted: i=1; AL+hErFQeWsBnXKu5MeVWxHs4+SEAq2qwe6Cqg8F+iiXg2ZHy4ixbZUo7V4gfntGmfLP282dwnnG5NJivwT8@vger.kernel.org
X-Gm-Message-State: AB4q+uGR4nHOratNldiWZav70ma2qZ/LMqGKXnaAkpSOiWov3bZdOqma
	6Plide0cMoe9f35qHzM1+/rmN5b76UNVu5SQ90u38BxvHrZ4yi4Wi+p3SQlSkCoL5NAPp4ZdNLy
	wWQH6xSDfQh70YNmTf5uGKb8uHSfmQm8=
X-Gm-Gg: AZFdTZe+d0OQj70So5EbcGysqFH+ITLikVkfFtH7L1XNcUTEF4LIwIczUqan0kComay
	gOWWydsJmPaIZWrQKL2zRm0qWMGPECZZa1OyfYTM7QiLKA020VZmhSXxBgxPd2I7dfPL+eieGRU
	mN9ZTa/HK5a+aFx6/m7qVjjRNNjDk4umgizVcoq4aEAhg5Nf18/ViFGpajEsEtIzsUoolg3ekQP
	ibmgCw25wtlLvXL0XZ8aLCA5kITwql7zRFk6YqdyVm6HR11mza6gMyhuOaT1J5cZ8yVTqDnLq+e
	SC2jR1DNdDzUC+Vs5FfJloErgdRX2hCEeZtXZrrvenPc3ptPUYg4RoVKAr5GZ7uq8G4k9kk20uo
	SueZzQpQFbpSLABqgHdCS8RhYwMLh9pnMEqtNFZHL/mwTxw60FTr+5HSlpovBihFzy0mO+zb4ht
	JrnwuGDcisoubreexIrg==
X-Received: by 2002:a2e:a813:0:b0:3b0:2810:8c45 with SMTP id
 38308e7fff4ca-3be7cf8d763mr816981fa.10.1797654628253; Fri, 18 Dec 2026
 20:30:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com> <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:01 -0500
X-Gm-Features: Aa3M54rziLyb3RPbYr0Ak6zQiW6-KV-pFkpIZ1b5Ao30h2HSyYkgkvraiiLv-eM
Message-ID: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the SSD1322
 to it
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Amit Barzilai <amit.barzilai22@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Javier,

Thanks for the detailed review, much appreciated.

On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Instead, what about adding an .init and .set_contrast function pointers
> to struct ssd130x_deviceinfo ? That way, you could for example use the
> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
> .init, instead of unconditionally call to the ssd132x_init() helper.
>
> The same comment applies for the rest of your logic, I really think that
> you could make extend the other ssd132x helpers to accommodate for the
> SSD1322 differences.
>
> For example, having a device_info .nibble_hi_first, .segment_width and
> .needs_write_ram fields for ssd132x_update_rect(), etc.
>
> I believe doing it this way would make the driver more organized. But
> maybe I'm missing subtleties, so I want to know your thoughts on this.

This approach makes sense, and I'll rework v2 along those lines.

My understanding is that on SSD1325 and SSD1327, one column address is
2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
and 2 bytes, while each byte still holds 2 pixels. My direction would be
to use segment_width for column addressing and alignment, while buffer
sizing, pitch, and the packing loop need to stay at 2 pixels per byte.
But, since v2 touches the shared ssd132x path and the init and contrast
dispatch for existing variants, I'll only be able to test it on SSD1322
hardware here and not on SSD1325 or SSD1327.

Finally, before I re-spin: Mario's connector luminance v12 rewrites
the same contrast and backlight dispatch as the .set_contrast prep
patch. Should I base v2 on current drm-misc-next ahead of it, or wait
for his series to land first? I'm not sure what's the proper etiquette.

Thanks,
Fabio/
