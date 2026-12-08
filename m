Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728433;
	b=go+TT+a9zwqf88hnpBPit0sNa9tjXIcjQaQS3J6cGR4DJp8JMV0C/vW8pyHVDvdlZ1zE
	 O3/MPmuehPkzSw0PEVTCMGDA8T22JjGEocOPARY5PwYk8vS8WrvN/ehjTn0bvu4soaVtV
	 nqBM6s0z7CTawClZbJej3MgrsDDloXIUYat4zZWY9qAGrL095ygpcLU2gSwB7Pwz3o+tC
	 X4SkD4iispkLUeSysEIhWJom5XAyGEljvBc+9UC2OqyXo55ctJvM2KNypelZefzoQezqi
	 s5IzWjS6Wt4II9CcRswhF3HvuyjeBAcpPO4Mx5iCUgqVhQQ71KZbmXuvOZuj4beZWyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
	b=C1aETVkKWlWWRTK+B6pQsGnmFhvIzf6HUjzLDIuaMsij2ER+5IFKLEBaIw7tXnh3rYhx
	 0UuJiDa3N/CIBNQ6yCrqsLwOksu+7QaEyLg/U5ZWxRSqTexLvwrPSiotoL6mKNgnXtYvi
	 jpszOyZ6IbUw/WhxXrAcTuwyii8JFkdfPZWoh8tGKHE+R8aycMOnRP9viPhOJefKKPp9s
	 9Vw+ipKhowBVKIpykmPZ8o9fVigexUvzCgB6FYu7C/LKug9GddC643X9lnU+6R10jWRll
	 0tLYGh/qQh/RyydYS3KW5R8xcrObEo+tQYEL2385PTVGWvzjpU++odSiayykMWtWwJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLUB94v0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB442606A681
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB442606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLUB94v0
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1508685e87.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728431; cv=none;
        d=google.com; s=arc-20260327;
        b=Wkq+xRUWWVV7n+jEZE7bouv8oKdySMCff8n0nZ9hZ1k9o3MBAwIp9UK62CBsrEUFEA
         yS9aE2T3ijyuSaMvZ2SLWrQ5tam+I/ha0eRV/LlUiqHfsXMMniPNhwazY+LTddDkAJvF
         6An6boptQg5/NyzPrfp5i5AZqsn/1r7DBISy714vA6mw3wSNy4qG3jadlaQMWYImAdOa
         LhqkOlRSO9rzc/+nSh/+J0ddJXDhMmOBvW/AlqrZhRHknoC8C6E8sXH/kU2a2BJMmcBs
         18gsMiq+jINqPFCPuRnNYo3AcakoBXquvmWWPkAnSaa7K1br8dWq5zIAsuWfPg/4Ec1h
         P4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        fh=LevCzOjQBtuSNzWSY+4BZVdE3/DgLZKA96JjgeMkZz4=;
        b=jI0eZVSMYVyYo2kIfaGLqc6hsLhALO95l1yaZsLregcpVO4A4mF+3lDkK/bTYCnsxx
         r686S7Xzx0bfGoiEM8r/t2JwuIjkcARRQOhG3aclwk0wiMCiVuECQ+TACtgxzxu+praK
         P4IHD+gVZNi5o6JXrekdiKLSb9cPPL8XgkqzCrmrMKFtY+/7RTmThocLjzp0thNDiFnz
         OvpLgkXhZP1HFzSUeSTP3wP+/p2OTiR6FUiUm5eiSr2wgTISISvRbvekUruwC+9+MnZh
         K2iUxfzpRIdNp2qhTTJMPkAcGXGFl57sapoNf69kc58Xns5EsEClignP8BM7rXL0p2Wz
         ZlCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728431; x=1797333231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=BLUB94v0fqn+kC3yW8Kh+BSz5z3wy4YxT14vp70RnZPn8DM2SdZL2ftOm8ZvF6KWE1
         eQF3/RJDk38w8APtteYvKN0wgBjBR9BEtDI+lZi+xyqbr5keB37aqbFi0r0Olb8XgL1+
         GhxLT/tYqqjnVoA51UBZ0MMczAHaOnLVwjiq1h+ffPW+1LQui/txoz/xPquLda0IvUJs
         LWtQ3jpAaJ2Bw3dt9sPaGIvj0hAMpx1Sj877o0EA/j9rAltF64kI9nfPLKK6pvjrcfVi
         /xCmYpqGCOVrQ6aLYfZqk49KV6WCW9BwjA3HyGZXo91SKfePXYBf7Vb6tzqokIqIkn7t
         IoOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728431; x=1797333231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=ybKkatfV0orykyL91a4g62c+Jv3EAZCaI5gvjcnAHoWMHn9bVz8MCuVVVpFqTwXt8r
         R2VXrBp31sfrbyDu4I7kuftQ41TViSyVVxwbvNbxOlz7kIkKhLh4D8tsRBup/uRnBATM
         WrgYILYxNmr+Ih761norX4+tRACTfAWDvLRuMzeyNM6VwJS7B4oPgWqAB5UPCTFqGuzx
         6Dq9zEwCMq2NaKmhXWosSswxPLHfo19XOtEIAadrUw4FfNDeLecmf3JtU4Hda67Cc4J5
         Nms72h3AS7EonE1Xmae5eMGBveLJyrsXcM3fm+Bf6ZAQ/UG9iofOzf9uxPE/Z1c3vPQR
         eFwQ==
X-Forwarded-Encrypted: i=1; AL+hErHlSDSrGwSg6HsZL7IL8pV3lzQNKCHxZOoR2t0wlPm8x2XaKcH6dkNlPYKRjKOLolaNi4pLbMDSO9Tc@vger.kernel.org
X-Gm-Message-State: AB4q+uHZiCC7Flfli8jNUJvKR4D+Ch2PCL5ar9ibbNKmjIn/hqvMjdmx
	k0jphA9Eqg+dbNxaeWiBZjwHUluglBzwVjmFvasr9MU3tMnOA8K+P7NpgkD98DvTebkjuRL5gfO
	KubVD2/0DHAI9yv18gi8VrPEJdt1B+Mw=
X-Gm-Gg: AZFdTZcPAgrL+/ijirPmlTMeDdepbZSKqG8BK3gHcitg5aSlM/mAAoUn7cgY6EanP7b
	9xFFguXaI2sRLWQkDfnf5CIomBtSRJhQn4rVTCX07HYnu5PnzgN6f+7htQ1AFSpdgZlsbou1A37
	Ry6FKo1R1UYKYEiDNcsdUC32HwbW3H06SA/bjVO2L6XkmlS7LGj6vbDYoJTLNhyRMnyo3EM6Fwr
	SAx/On8q1ib12xq4/5CplQHGxfDWg9Nx3GpAhDmyrJmQu0ZPNv/7OEv2xIyyEK6Fwf2yVhm3PPA
	3UQfZ5X7Pn05U3y8kOJPX7s37352mjMqhHP/KnHcX8LSsugqGQSTn+CJ34XNo7Tq3qRbFC9fMU5
	hTxoXMRg50pRpS3n17ACFk5/g+C6mduSla9sHy9f2jyWPgsOmesKiaIIOigZz87ahoUacbXprAm
	jGQ5LEs5ZFNGDRrp3mQTsWB11pTQ==
X-Received: by 2002:a05:6512:1095:b0:5c1:ace3:131a with SMTP id
 2adb3069b0e04-5c3861efdffmr3031228e87.48.1796728430757; Tue, 08 Dec 2026
 03:13:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com> <axfMG-xfzK9O_ePQ@owl5>
In-Reply-To: <axfMG-xfzK9O_ePQ@owl5>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 8 Dec 2026 08:13:39 -0300
X-Gm-Features: Aa3M54rbIc7s33PColT_fm-I03wEk5qIqG7rTAu_J1DJOithUJvSseCZIdJtdiU
Message-ID: <CAOMZO5CyjSbzF8fS2BwKBUT4K0wyP-17qeV2qEcmTeGNtAWStQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Gary Bisson <bisson.gary@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>, Frank.Li@nxp.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gary,

On Tue, Dec 8, 2026 at 6:21=E2=80=AFAM Gary Bisson <bisson.gary@gmail.com> =
wrote:

> The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
> adapting from J5 to the KLT connector. That J5-33 is actually going to
> pin1 of the module.
>
> According to the module pinout, this is the strobe signal, which is why
> it can be removed as neither the driver nor the firmware support it.

Thanks for the clarification.

I have sent v2 with your explanation and Acked-by.

Thanks
