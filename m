Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797774297;
	b=GWAsVxTeKMsKcRGn1Qpgdo2Q2FSlRNTGxkCuF7q9cqnuM1sY8E4XTxOuC14MEtGkrYz9
	 VYXe+2QXldLtCRMe9bnO0CKZ4mXE7y9QC2XD6FO1FSPzwAF9/IwX066KcYikVhfvNaPYq
	 BjU2tuHxCx9RYnL+dYcMeu6cQE8Pq/9SpTLk/8KcymN88Kxil7gHt6pIE8+TKq4xA51+L
	 MyoOO2LxyIgFSrAA47gLHuTZGVRNQ310tV0lBgC8xIHdDmXcLon39Z126krzbbBDbeA/C
	 7VFfTWevAhl1FW1uGPEDcnS5Yw9xMXgfZsUsiYdmaDJU0Byrz8yPflbi6uJjXPOWEdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
	b=rKmL9F0zVDXHZPhzfIESSSdTLeywAa8TlqZ0mud2FKf52eUy8oG+Re4b3E6UFflTHFRd
	 CGas0OAwW8ggJX/Zzz/subnjpM2JvdxdIavWXEng4OZ0f4YLgizJbbBKwrbeDEtn0HSKJ
	 +9cTFaXKx1fmXzegD6lBU9zJENqdhItfH918UQrsG/Z8cItMBs07XgnvghxouWuyygE3b
	 3zeoUGqWKUYaiBoAnU0SuoaICzadheTGmr7oMx7bm6HgqTysJD1FlqiH9A1bpbeLynYAq
	 +9c7KNqqGpGzDIIXA4OvEnCqkRlM7zfpY6gklvLl9rHs4jwebgKkgerZc1sTOKgdvMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHZvQt//";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702BE606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702BE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHZvQt//
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5607159eb85so10171861cf.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797774296; cv=none;
        d=google.com; s=arc-20260327;
        b=kBn8GPGqvDjGywgy42IwH3V09Gl//fR7XsRu5k2xuhJ8dY1FsPVdDOh1IydXWpIF2m
         HQl1zaThbRDk2ajUmY5WwYkdhAm5yUqN+t+rmn6XnQuqWRRgoeqs2tZMQf9blUcZpZiT
         Sy4CZZ5PIXPBLNksIHEj2y5bFuDUNUAKsPSh1FhmPRAxfqNAdm2Z4eRdwvL6vSh6wvlz
         iny9TMGmJFuidSrqgLdXQDkhhQYOXLrLL5uzy7/3avmGT4KhzLcjdZstUEZJaXft7rX7
         Oj7+h8lI4Ym2zvTFyxJB2c6ykocp19BDuww9Pv5wlSdOW/WhH47hkcAduMElbeK2SqE+
         ljXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        fh=RsdDqxKeDVaIDRnjLTJBScOcIyvA2niDudK2DWSP74A=;
        b=HkzraypKgV09Dio//BgWSN8PhzGEKFFPVH9WQlUyjSYogpRhG/2hSWsElb6mcHsyKj
         gRLtfKxkrI6J84OkXhN71aQQOkFSXzdcr0V/Ovc7Vu4cFhsWZTs9Bwz62/N+IjfNU6D4
         6GOwDtbDK36REW8MQg6nZxnGTbLpL8njx7mmM5XOYBz3pRYEHxCD5BJ9dGrFHa3F/uAs
         wzINhA5uBdeQB4zIW6fS+feG51zJ600hA7MpcEFNx8LZb8DanoFpe2Iv0CGjIyMs/gw3
         IjceWVCo06Kv8iWNSow4zJeZNuaUCp7GcB1qWQjwPrY1s0QFX/6DRt75QfixCqsGsLVz
         7tdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774296; x=1798379096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=bHZvQt//l3fA+1kYPM7ySp9I0oyv4CMnWC7caFVuzp4Pr/fdMFFvapLs/EaPWeMp6V
         h7XY5Dn0M1EEOUORnaXjzRoBkkdKpCmSlNIyROrag0N3EO960BesIy0W/U0Vujfvz7jr
         GO5r2AwIN49Q8GKCk9cKnbzoaYCvHJoGxrMEGwcVcfte4HD1oGwsXvSTR+K5G/1JDrFl
         jioPrVIHBrJh1hNQiammf4/DMp4ll1vCezkg9FUZ3/WpZ/OI9N1skx79Dcz7tD48lYq1
         u4XFm0utd8ls+9rMo91TULBafTnoqUsxzEVrvzVQ9CZScOYIhlDQHkx1DrfOMWh10EWO
         CLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774296; x=1798379096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQjGwbvKrQL84qhCDqAjc26K3tv7gjqZM/GxY4crcBk=;
        b=gz3AD1W71zorqiAJF/bamqrLlFnRzDySy5tXWx25Aw3vVzfWuBEFGP4mghY1NbcYJw
         kx51A0hTqZKSBIXiImowqiN6KqrG+8Ge0FtTprslpIMS5jx+uaWZnA8r4ywngQXfcJWT
         N/308vWDXENa6ukyIjFJtlJ9rUEjhSv7qmZm9kNyflrhFVzwpeQvKZUFRwmCBe1JHBjS
         5eUNmbq82+b5QGjMdLHN4bA3BhrbywHKCO+u0Wbj5DlcxAj5kaPgFRTndRm0rN7/W7lQ
         w8tw64qWu/xMy1ZZY9ywqEb7IGbZNCGkZjhGw5zyp/fzS6YLkerUzwmF60pqUbciTS48
         SWKA==
X-Gm-Message-State: AB4q+uH1W7Sku/TcE32kaejO/GDuXN41NWfWv+E4uVaDUmkNcnNEvQ9V
	20IXpMP2qRa5TWs5S7EwSwczyfI6he2kkuimqoPQtaDRKBTmBqN3ZXJ0dsSDhKnvieYz78MJNKU
	ruFIHfkRwKpcMCBwTjK196lPvzSMpzvQ=
X-Gm-Gg: AZFdTZcUY68o94ui5WRAUsn5lczT/I2PoefTijK5ncou995NHWJNHiaciU2NuW6rSvz
	HNXtKYuNHoY6Emf9OueLtG2rl676Zpt+VbDVPE3a6ZPGtDU6fH4xBk1VPNpE71a6P6ZUEOBAK/2
	cauTguAk1pATL6zcyAHJI0AZzGPhbCrAS6KQRkoNAJJT0i4ljEBae0WUn2fg+ugZ7A0RnSAbhJ3
	B6uRRCRVkcgvdToZ0e6lJfHUmtU5CLldQPu2kDYq3Lu7ifh4j9JF5MFsujBsSmh3NCvS9bTC+dl
	h6xzH/rOgjupCA+9QCzUIWEHeLocZDUPJDVBeSOBppzfInYu5pAHFO/1yEYkL2QVHc7w6OKvNXX
	Y840zG9oKNcxXK8vrHu9QBKmWzIovBZRoqiWpxJquw37Sv+M/uGBJ5Oy3u9qh4snag+YYcTW44s
	9nuoBDI6Cfwh219y1PdrJeuJEZ6Xe0Lzmhya1d
X-Received: by 2002:ac8:5fc4:0:b0:560:7791:8ead with SMTP id
 d75a77b69052e-56077919368mr33905301cf.20.1797774296336; Sun, 20 Dec 2026
 05:44:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278630@kernel.org>
In-Reply-To: <sashiko-outbox-278630@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 13:44:44 +0000
X-Gm-Features: Aa3M54qT-aun_GKCKF2wCsT2KGPbaiFSoZTvIZxnVk9qddVQ40w6fCChagPb1R8
Message-ID: <CADT+UeDn4=5LC8qcROcLTe8PqPgHwswe4GjJCJUML9gYFhjh7w@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config symbol
To: sashiko-reviews@lists.linux.dev, linux-renesas-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:17=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] soc: renesas: missing Fixes trailers for omitted PM and
>   PM_GENERIC_DOMAINS
> --
>
> commit cfe21b4b28c7e6b7735acab3f0ca01388db26747
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> > soc: renesas: Introduce ARCH_RZT2H helper config symbol
> >
> > The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
> > but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
> > PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
> > selected.
> >
> > Introduce a hidden ARCH_RZT2H symbol that collects the options common
> > to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
> > select it from the SoC entries. This fixes the missing PM selects and
> > avoids repeating the same list for each SoC, so that other SoCs sharing
> > this IP (such as RZ/T2N) can reuse it.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>
> [Severity: Low]
> This fixes the missing PM and PM_GENERIC_DOMAINS selects for RZ/T2H and
> RZ/N2H (without PM_GENERIC_DOMAINS, cpg_mssr_probe() fails with -ENOSYS
> in pm_genpd_init()).  Should this include:
>
>   Fixes: b19376dee3da ("soc: renesas: Add RZ/T2H (R9A09G077) config optio=
n")
>   Fixes: c7968f5e7c7c ("soc: renesas: Add RZ/N2H (R9A09G087) config optio=
n")

Ok will add fixes tag

Cheers,
Biju
