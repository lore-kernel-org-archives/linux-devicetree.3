Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286912;
	b=p08ru+mWUT8+y4keljq3aeqKPmB6nXNobjmN+nAuRVEHaC2ca2lU/4WVZ/RD/eqi19Rm
	 jq1aWIJuePjbikuvWnsTKxV3ppU9Rdx4aqu3hDp3psmC4GOQLCGL0UHe7NuWv/n9Nl0sI
	 44/Qv35ZUApQ4KQaeuk7OwTAVVALikhepo5OnIWZm/zam/oKzsCw+0eQ3Uq301bbeSt2x
	 ta9mJuEKcpn51/qLTYIYBdIY82LHcqnEYXMcSEvTnWg9IlvH42wk1pQtFYJvkEqRKkH0b
	 dIxVOjEqhUDPqGD2mlS6rGoeB00ozTbo53p8LkUYqRvZqBFu08XF0XQ+/SlX5vxTeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286912;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
	b=bbMPrqPsLHsqKsYhZ4u1CMX4z3Ax9rvBcJPmii1KmOAEi9aVNru2yvTbDy8oP5e1NUIN
	 cqrE34A9RCFOCVcLOiF/ZiYU5vQREo7Ykl8WdRN5BKBSZzJJuCoJUBF9CAQnARZqzq52o
	 OEMmMqg+WjHxFEB8wVJNoZDCsQMBYQ4Qm/RYfKdf4upaPRQil6CqUeJNzKrznGK7+Dt7y
	 9RDZjsnBRfXvqgPXb8tax8cyHuTM+F2XhNVlGm7sDtdpD7ppbVB7wycZWT6GTJ1cV2wH3
	 brE6mp3T5o9u+OoNpWeb8omi6EPu4yAvFE1VjH51IslpEdiJ4TRGYr1CR2L2Q/TNEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8848606A330
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8848606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7cc013095d4so5698654137.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:35:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286911; x=1796891711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l5N8bttShKrR4F6yFW/KO9nK0Dn2wLDbtmHN9iy6d+c=;
        b=IaYcQK0IY4tcLRiYq0kQli8iUQBvF/8Ac+Gl4tNt9pxMt99kK1Cdaxk4Id27N/2hY1
         8BKJER8j+D/19QHRNk5VkFlkhRZWId/Osk7WqwtHKdHr6tRo5rLan7dzDqxnKpzR115h
         2UThJ09mM2C3wkfqzN71oNYLay5AXN1L6XpfqAE2LtmdNhSqWGpouvAwYVYMJG2en/ei
         TAbAASkHzoQXKES8BBJviJRZo01LTI9pcZ6kOyKrUja8RnlxeLnrnzNhUZu0itw56pUs
         wo1juAypIclZQse4vy+THq5MRSR5JbLhk59Vklbj+ESCeINVAYAE94N4I9gcJ+yefKYW
         8FDg==
X-Forwarded-Encrypted: i=1; AL+hErHDIur4wSx/dB4y+KD46hVQ+Pmh4u6xqIvSza0abEXtafEhaoq7k2iaYViky5tW07M5oNYgvPNQms2o@vger.kernel.org
X-Gm-Message-State: APuU4Z96PgqgE7aeaPtNftlYb2KaibEeUyN4f6Q6br0ONUq7YT/1Ss4n
	TWjYU8TEzN1cWPHhQz1SEOSbGBTBHTp4F5tYb4WVfEc+lMTpr3XgeSFFq3YyEHmb
X-Gm-Gg: AZFdTZfRCP8mPXhFdcs53ib2t8HJLdPtRFlGOnQ8ioD4djlKz3Xe86m1VqP3AxNCdmf
	mbFHYTj2vVKpHlREPjtNklbQhry8DxNdSEOK4daVJm2PkLoqBpm/XRLgWZaGFQCk9phfRMvSuoV
	GooPOntpn3LoLTZGginggmxQTGulozAFm22CC50f/It9G9fYl+1ft6jne40iPNMXYIGB1TzyqY3
	qfNHDbf7F8FAwwVr7dks2y6TvCMC96kWnvgKvftbGmVPjLR8lxWXZWspFwCmXW/r1taNZrB3d2v
	TSwDZGVgrKwrrzUVBog7727uxTCQUqKgKC+HAS6PxtJ/5BfHT8yJBpY1RFvMDVL0dri1+i46b2q
	CTj7+r7DBQcK6qSh2NYIro27G6KHe8FRUsVgoO6azzS6QHFoS01piY9OVOgf6L7G0YAjFbs9y1K
	cyHpIOwrTxibs/uGTGYk5Vo2fIEzW9TU1WB6dGdBF7N8dd1NNESji4i0c1VXqZfaXmUArgaO7A3
	iOg8H0XFi03x6E1hXfKf55rA60oXvcQ+WF32QJFqWOLtySH0614YSrvqic5kLn6VtdrKD4cOk8l
	rzvwIwI7WeuygX7C9yFrqOE9YAYd+lKulFYZFpe6xmMepso5fnss6/bejOvow3uujA==
X-Received: by 2002:a05:6102:2ad6:b0:7cc:2152:4f95 with SMTP id ada2fe7eead31-7d72b3685d7mr26984632137.3.1796286910662;
        Thu, 03 Dec 2026 00:35:10 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e8265e55sm44398095137.11.2026.12.03.00.35.09
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:35:09 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-745497ac8fcso5156654137.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:35:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqLDBzXYllkO3cf7JEjxT5RTIxW0ZrKwqPg1zbZPvM/4gcok7iOcrpkAdbSGvRAPJId0aKlMnITjho@vger.kernel.org
X-Received: by 2002:a05:6102:580b:b0:7b2:7490:fd75 with SMTP id
 ada2fe7eead31-7d7393c670emr29218067137.7.1796286909487; Thu, 03 Dec 2026
 00:35:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 09:34:58 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
X-Gm-Features: Aa3M54pFsBFIy9uW9H7AvuQVWQac31oE_5LEnQD0xp9mkknr3_LNPy9a4G1BIGU
Message-ID: <CAMuHMdXphoc2Yv=6QwWO9KL2dF9t_9SoAuJawPfVhZf9=0St8A@mail.gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Enable the ADCs on the RZ/V2N EVK.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
