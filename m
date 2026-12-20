Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775620;
	b=mGrfhiOI4yvXGVt2Dv4t0zTDdznfHIs/y+zljqN+ux9oE94Qm+U4vlK3wjUpl32Z5SUz
	 Nz5gUV64fbmUx4tq7gihYwzHvOfXQF8/lqZ7lmHbfk5bQ6FQ6wJ49YfbepsfxKUHEMhNG
	 vql01N066j5C7dXbl+cc+8RNF39qQ7P8BnZwgzo8HSdCklS4f2NGBq93crIUrZkjDrFKE
	 ZjGZ7Z7ZDxmdgXWJxj/Rfd9OBDNKgADEisYqWltkEdzgWlgBRNsozzhktFESMz2/but9D
	 Oad1fMZa5EjP0W7z36FnDzyF0LwWMSJ7yb2OzbW7KT1nPZ4I+4QPuSBsuU0ui1xti7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
	b=2H9kdxOelrd0wbFvvJ/7PRauPmC3DbRKVpadsvfSU90bUoO4j1XkaT9386gF+43kqZKW
	 YsseVUNR/0GTj1o+5OwYj8R+VIT4PMuaXL75UtojIFFVx45P4JA2V7R7/+OaPxATskLJ/
	 BDflxVGamPMX7vtkD8yh7Lc910Imh2QLsYVYIr0+7otfaGHRpq2jWElZQSD5lMsE05eU7
	 sZYgYVmd65Gu+bYCdYoZUbgaltUuyxMAEBFmyAGoU8UMrRGNKJ8V3BOX933z0woZFXHQI
	 A1GeT4m5gimaykLZ0oVx9PyZvWhOrsWzsso77xLcZMlsATomnZfONIIPInPEmUaBOQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ObShC/Zb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8409A606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 14:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8409A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObShC/Zb
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e717f7c9fso38510191cf.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 06:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775619; cv=none;
        d=google.com; s=arc-20260327;
        b=J7a43pD6pNBmxbDbubxZ11gc00n0xpmoaFq+tA/AxkrT+jQo144hKVaiy9/DWiKiYl
         gHPypVfhloZzCoa6Yfl9CV2c1bKAxPlfExrfbX1B4GRUrzOAYa/S2v95jRyxe7APZkzL
         jYvIuUfbPTr4VN7jGXlRY2T1QVra8BnuSHF3DDrvpIYxNOsLnXcnECyjKEY9zpqMm2+K
         TILFvgSxxpL0mZHdRVnB7ucwa1/c+sVBMAk04IWTceQR6gH25DXIKAR521BFiwPt0Z7i
         2u+N6bwUq5ygfTO00IECBcYIsmmwT60j9tjuI+cNtwDJw83kj6vvBpa87T67KCrNQmgD
         SLfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=eegdnsRXrEnnrl+zxy31ObN0JXgunxDmnHXNyH52KOFN0FOgmvLQfz5ctdPLfBa71Z
         eLcfrp6KxciP5gFhDVJLiLXr8h5fj5O6nUmVD6JBKTMuzzVrIRzRj0jYDlo8GhxzPLGN
         F/yNViO9NjxUuPV6gR5V2UMpRWkWlM7AnUj0mmXqRxgyLYZz2Q7OhqrDQxmZTT10nGjO
         IU00nODc3Z+0GzYIyIf2N0Kye4q8E5V4qf9M4NudM8bx4C/0mP91H/MzKzCkjwKCvOtC
         vGnAhEQs3BdPbyuJzRahPFOxHgH9+lZ/KrrKIkqnvAmknHL6HBAJzIJ9mvCuyRKsAGDa
         lnrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775619; x=1798380419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=ObShC/ZbgbTokj8ApzMW9k0HW5w7xGTXji1PwPABs4+lCEpiMBl8zn98s2MftivxiM
         cR9pc+89Uz4KjziJVsu++3f6HFg2lLvr1yipc3u+Z/BeuUiC3jTBZWo8CMtwAwT5zCfE
         aCNocZVfxp7JlOCr2T5ZwneqAW0C7RRbPMo0b4SSGDaK2EAdDbEt847FwhoYD7L3wCzw
         2yV//5Wykg0jnV6duvt90YWRiRIkB1h7p6sQR8A083G/Y695bGIZg2i9d5JzO+f17XwH
         MzspBK82bqKnsss5pYAu8hjsLddPNuY1Tar/M9Se3KDRp5EPXRM+RZ5VYAVcc5WzuXv+
         /Qsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775619; x=1798380419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=sv52b8GwS7csoG4GgqafnePiQX+nOzUDkj1x+Yv5Am35nUXk5jvol2fVqDwGfQwEES
         B9ap5cd121B1QHMp6V0QmqvPW72KKCt8U8JOKZZw5fiKDwbHQHmRgD621euviMRiIINX
         DHF55leavT1DvDa5PQVFZxX5TRtI6n+cCf98UPvBAVXyZGiF7Jz0nfH7+E3CiqU3tFEx
         B3Z+9N4f+oCJlecAtHERX3TvdgsoDLJDkqDhchOFd9rrBYRuNW3yDwtL5C+zB5v6VTv4
         xkR7Nb6tYtvHede1OoDwmdPoGQYO40PIWx5frwMmyfbj+CDMKFzmEEGsJZfyj1W2vjjC
         SYkw==
X-Gm-Message-State: AB4q+uFULC/seRVsGJVGXXvoxD9Zaf2T/15DitFhvrHACbLmZMK0cdfl
	trV+pt9UUEBeFOdv6QkVESlLDbLS/xkl1s5Tj5qazVW+xg0zYJzKcR+6rhArOH71DWBHPsm1nLk
	HoPE+cR/DX+N5gLeiakFCcTR1si/1y1Q=
X-Gm-Gg: AZFdTZddJev13TFQE2RVKtWxl+iwgD/QWFq1Vb995nYnWVSQlesdYOsrLejxsY4rM1G
	/y5jNoTFvX55und/Vis00Sr97TAcQPBJVr3uUEUgrsZQQW1BsKpVYUl0PxDts5HhluxxYh7WS6l
	L12MQRT4+j1P0T8Wm4oXR/Knt6MHRvycil2qOKS707W6JuDpxI6sp8+pIYSKoSe17ZRr7beBLcV
	bH51BU/gV9EXulHrUV5ymlDySZ0dfel/lqorEk9ZvL7rk/DdTcm7N3APVq/EZ9X9XjRCMaQu8R1
	HXEDNkBEfdg1G/4QjtB/YNm0mYVJEQHsX2DCvRLp9sqz60yobcAxG1pFhxyn+PlCCzPm5KDFkdn
	JyETupqtwOdRxclqQYeKqFcmt788r7HLIunX5PMgXjMWH/MOvtVDLEhehdbRJZun5D6tOMjiHgu
	9k1ih7qVVlX5BC8i4=
X-Received: by 2002:a05:622a:34b:b0:560:74bc:e97b with SMTP id
 d75a77b69052e-560750aac3emr43156441cf.70.1797775619311; Sun, 20 Dec 2026
 06:06:59 -0800 (PST)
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
 <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278632@kernel.org>
In-Reply-To: <sashiko-outbox-278632@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:06:48 +0000
X-Gm-Features: Aa3M54oV95RqGAQ-45rpnKE7J8p6NRWXv1gOALH5fLfh-5TLyZGFqDPUVFrKrsw
Message-ID: <CADT+UeCjjk244aGHuE09VyQRoFgMDMB-vH22j43_bwEK3L4YqQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
>   renesas.yaml
> - [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
>   sci1

These are documented. First one is queued for renesas-soc tree for 7.6

The later one send to serial subsystem and is under review.

Cheers,
Biju
