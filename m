Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620615;
	b=SXJa0SCHN0Ian90m4r77WxhwCfiUKgnE+zeZ/UwBucyG1esf0U4yxLN0vn0WCURYI76B
	 dk2uLIcLPQiOdCGPhidgelynjxiUQIHxTXH7qggtWROJ8zBq0BS8MxWqxmNZsIBE3/sg7
	 m08D0QqOFwvUiLssnGx2rIjkMGFI2ia+IEkxImpC3yY2OtKYaCTYOVPIaL0LnmXfk2dWi
	 tSUfmOih2N1x+Rzi4rQ/IgGSANTvsO1IB+Mly4hXFFxF6Jk8Zx2ZEms5K4zbP/VgXIm29
	 EDku45cTLatEllwAKgiIsnD6pzIrtD5qn9JaIV2l6sEs/RfzOy+9XZ9bPLaQCG9JmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
	b=jb7I4rr3WJnWAzLs7Ho3Tw6HRrQeZy6oSm1LWKbkY7v4SAkUtm//E7sQbrmseJyycou1
	 I3qLdDzRzHszzQcEok5kidYb2GAGXboghxfnfG781a2iwtmTdD92XBGH/1ctY+7jE78G3
	 a2smqbzv9A8Hvay16m4yOVhU3XxjmnVajKk5VKm4B1zaBklrytuYJPEr4ZUg2KzxOKhS2
	 8GKO8krT3ckn/k7lIhTzgqu+x2gZ58eKHD0O4TtO1Ch5ixBM56OJkjzb4Zg83YdhJwYdm
	 fMnBugwGi/6SEH949yXzLkuzENOpmXBA0wseEDABYnaA/LKnUBnkIU+X4ev7i/8av+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5641606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5641606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19821955e9.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620613; x=1798225413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=AqLQzxoer+5NEnmQjeDcE+hBB6ULvYhppX/ympQ5w2uKNC5ldR0qT0uR13Q44+TxGc
         cHBdW0fE2vC/kiJbevmVwZOOOH8MBrZoVVcUX1yocaVPE63D5hE1LNw0tZSPEsLJBScv
         +MWIGpRt3xILw8Mf7mWDhebxyba94hexQrKcAm8oyvAmt4b6xUJnd6m7qw/2FUVFLgc0
         LJnjh8sPvW/K+yZxwgaRSck3bTBBvTbDeB8CsMGsBZdCpeTOhmojyOFSczIa5xfSG46e
         Di7GmwExwMdhwMwSO4PxSKAl8FxAtOardWAbqh+H8MdPb8z5oWdOVOV90MycX8OkWpkW
         Pm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620613; x=1798225413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=pCNB1+c9dDHEpj3prrQGRyp5Q0t6/KH/omsd1Nhg8MZlrLG2ETixUiQD8uFV1eOoev
         rtaOdiMkOLIuY4SqUYhePnOYkCf7iwGPaqA6aBJGfZmLOHoJ+7zYLqFXq8WYm4NfDl7z
         jYCmQYquxv+1jq1l3IsW3fUmyOrKZYuu1IfNyeiYQtybpyLneCGqf0ThLGSeUzSvcEaK
         u+zdJtjhQft8ZnTnURSO/d9JWMw9ulSl1MWZWCkeXSD4n+FFaZtOx3ncD5piKBtCynET
         Twsj6VuSP7K88c7HXkawY+dgDhXx6PxpHYdIUUnXKgCY6hAnNqdAnZJRmE6jm7yhJvrd
         9zmA==
X-Forwarded-Encrypted: i=1; AL+hErGPjgbtqMju7WIkaiSaquMGga8FXJcmHKBOqqCvv9co3WwrNkh1kFHScidXz079iwPqRWl8AUqmZiLD@vger.kernel.org
X-Gm-Message-State: AB4q+uHVH09VLRwkEymzAVKAEWip5Gh/zN9+mKpX2ECmu/+wo0oV14Yy
	MycYsTFNxFvpYKa98xw0OjGptGS4dT1n3f2Fzqigzys8CygGABAHouk=
X-Gm-Gg: AZFdTZcBmUnwXizFIy3cAz3K/7hhUtdQSsLmIfLg6qaHVLY2b8tZekQqINhLFZ+HouV
	CH4yFtIRQ/aTQIE3CcIzYPQcjX+vb8x3YuMnQJdMdzUU441QcHwTeimTNYnVO+1mBnjkUaS7WeR
	20L5fi6Ssa+cO7QQqebxXBHCQQ7b/nKekjU3tCbBIp/c6a7LZSq2N44V7MgfXKyDEiz4tLGJwEa
	JP88Ji71Pb1Mw6z9x+XuK92hL+LXBL3xleRiJglwIXKP4ZgFdVHDHbZ0CHPUlCAOBjPl+gMZMvu
	bi9d0SJg1aQVLhzGvv96AGnUP0v/thfE7iGoPXXRS6DIrRnwLNEkmTexwY6l+L+yZJrGP3ZuqKG
	jBEeSu47VMv4dWs9izEe5kFRTw5Jkp/KVtTtSvDxtbqB/Ic/sY4hyrj9kBZFOjk7DK+/8tfGu6L
	bnWlv+o3UzqXgzqoqenfItGv3goWXvm7vdcGIQjHDy9CK5RtP6YVO9i0Teo8IaX29HtTH+cYBmq
	9TZ326luMgQNAi0dBZem8AwqoxG9PDmR6WEGus2bZc+8QCM3L7psQNRuEGXnuCFvPLGVUneo3yU
	Ilr5OjmzmxYQthDYfbkzbP24LQN0+vISy6n5yG4z//fQmcUpcCQh0t6w8vc2yqqrNB3R8EUWNqo
	Ty715bCByL+LqKDcKjS/a+D/vbUsWTCIO/sdm
X-Received: by 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd9e0eef8dmr123502535e9.35.1797620612537;
        Fri, 18 Dec 2026 11:03:32 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm32533135e9.3.2026.12.18.11.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:03:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:03:28 +0100
Message-ID: <20261218190328.46030-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 09:57:33AM +0100, Linus Walleij wrote:
> So what about
> case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:
>
> and
> case PIN_CONFIG_BIAS_DISABLE:
> for disabling the same.
>
> while you're at it?
>
> Rename the patch subject to something about implementing
> line config.

Sure, I will add PIN_CONFIG_BIAS_HIGH_IMPEDANCE and clear OUTPUT_HIGH_Z
on PIN_CONFIG_BIAS_DISABLE and PIN_CONFIG_DRIVE_PUSH_PULL, and rename
the patch for v3.

Best regards,
Gianfranco
