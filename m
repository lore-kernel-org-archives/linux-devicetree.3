Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632249;
	b=2uZ09iUrj/i8Q3BEhzfFPji8Fi0zIO+rkL0OA80op6he/bZCN/X0Xkm/7lvh/RtjNXr8
	 ZkjW55fx/pLK+gvbc8uAyuuUsTQWvUb6JJ5XzQtFgtQIe79AtBq2xFXw+sRqIuVBSd+2n
	 Y6JcJrs2sab9sN1ASvzPfLJncSCO0rKR03xysPgZPQTUKaOkqMB9TCWlrD1785CRDE82o
	 XmBLM5eODtsndL24xRmWe3miSTWzWIlz607lZmsuvgO08ZgUCxTDjvkkPBRa3qE1Zt7Oa
	 WOQtuSaV5b0g1hGThHf2wybuEEzItyRjem2yRS9yGmFOd7KfPaj6BkMC8X/j2B809bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
	b=a4OzGZd2XFfNcDH47AIH0Dp330aolg96wZsVNPLfTpinaK3zJPuVFg5O3w2meRobeXUd
	 UQzu77Obw8TssEb4bS1tICHmqr1fQgVqn4/d8f8+sCNv5EVwpbBdj8a/pQHExkZ6X63rg
	 dwDn0MZuLifQL1HBiLr3cXfb6ONq4UJnuxBFDCVjHw5R8evb5LwlTPFrZm8pOxMSDvvFq
	 LvA+FGKWIqwJQJVfbG7iasXsPml5T3KWGf5HYdehN/4teQgyWqnox8hHV4fS6KgDMK/+O
	 /GcyzX4r0/vNFr93gTfek5+SULHlF8LwZic9Fb1ir2PcBC8iZG58Kc42cm2lQdjG0Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU+QGtOe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42141606A6AD
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42141606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU+QGtOe
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so424183766b.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632241; cv=none;
        d=google.com; s=arc-20260327;
        b=q6aqjnfUl4vPzrfgRq8Z96CdspG61VBLD3GRDnDIxWxJONsGTX448vsCE0hGe8hYIe
         yh+ymCIV7ks0wHB8tJROVEXCZlRKc1/DtWZxbUA72NCunA2TzURDNuB2MIuqOBQJYhAK
         02I7VeLW0lzwPUzzPFtwj2hJmTfiBJqB8hcKZf/nE0tVon6HDO/3TK+CFYj5dN9CIw1D
         ghm3SeAMwMxSjAbs1tKn9BX9zWbloi8PILNYu4HwINzIjjAV0oyzj4RF3tRoNO4b3Jid
         CiKMdj4YEGINhGc5Qvndl9oPoq9hJAJRkcdTBuWKqXC1cNkuJlslxRh1FOun/YnMz6yW
         ZNMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        fh=1MrTf7L7R0msRRR6eaO3hdmMOv9OfzjcUDAEr2VmJck=;
        b=PAvPE2SjDn08uzYdsSsXTNx1idAejxgxftxY++dNABOV1tDCRUNhboA54IUDk/YYQO
         /GvomP+T4KjwBKQdWzHwhS/pMYnCx3QipZIdiaJzTLBXKxddSoeSB+3imFZPbvBtzjhm
         5AW3LcBAbiLnnvteJKk22PM3kk/Uw7wQ8xu3fnbMVyqeEk9X7HPiP+tXatd6LyEm+tjv
         IBlmth0eKMvUJ/n5gdkvvh92obgU5ndGpiWEi57GtVhjhC8lQLnvcYMEhW8xz8E74/4N
         DFbW/3CmLVMMUBIq0RxHsU3aMrw2BOJ/WZRpafEmIruEFCSb+lccgo7kAN7FmBAw2sF1
         MsHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632241; x=1798237041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        b=uU+QGtOeJv9I11mBjsbt9qiaKizKeN35KHYVE2hu5m6tMgbTCgyh5IYbbq1oSAiX9z
         l/rVaxBP6uD+25EYB9epEKprW+FPkyZ3CaAJBeKSTtcheJ7td4tx4AcQ4GrfRNr4CQqM
         RmpHYwGnyFHy2K9eYs8Wsr5WNSaRo0ZrU+znW0jwYi1igrybheG1Pfv7h2vGxFbPdaOh
         jHTiMIny+awP6gvjqzeZjptRJfue90rRZurJyDl7ZRlmV+N/TidclyMLU+68wW/1Pu5Q
         ytWTnAdvY/nKVc8MR0ghRE6AOdnWL7iYaM2gJaHSdcdOaFEpOJ7Blp4c9nP3bXDDPAz/
         Z+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632241; x=1798237041;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMJJKx3d7UaHd0zC3LVlSxt6pxrqGrWT/4nnlPW5liA=;
        b=MlffY2bo0q6rUra1TdvxqZiJmIF9Hw4ceimCRIzKzzK5xoqe3xnP6LrD+rwepQS0uC
         NgPbHQ/0lI9hQ8pwTJgN1eQj90lLAoVjOCevPp5OkKCB20VHlgJ2ki5xh6zI4xYoX3S4
         7uLk2yUuQaTmPUh/+g2aXAxvrNHeA+k2bnGKe/4sjHZTmRDtDlvtKI0RzNMjQOZ9eJ+g
         Gn78N7k+p0TBqroJehoqEbbGSHLkoCCWNFAQGeXxJTmcpN0eC4NCueTeV9EtANaJZ4lM
         qkVPZ+pt8zrzLurw/7rnno6ptQptwhfRaQHqD/O2OeN83qcJOAufiBGtW6tJsHOxrcP6
         PKYg==
X-Gm-Message-State: AB4q+uEOP74PR9o1c86g2Ps4v3Paumy1TaQN/hCqlajU3UoDZV1xxeZ+
	tRHU1k1OFS8rJBUrlSBnQBEhqaK849192PCswVZhwzu6AkDIfJIBEjp79jdAmQjD8o5D7xEd6gM
	w0zQXRxlvK2YrNCt6GsCSGfEIMwJ/yRUV9g==
X-Gm-Gg: AZFdTZdTFR1MCwga8D5s22mAabzCBO1+7FJK0AtPFpFI7x3tMphZgUXtQ2ARXieOhWA
	QHNy5gdow8gN/hShP0rd2tuJtPcZ94iiUp1r0gINn5OTBxOt3bKbTFbUarj+mHlMCiyImXoIXTb
	nBYoRytqzCQMRK/MMLeT8B6HlGxL8KWF1QDey279tSDzhTnyWGup8Lv/45wzz4VbXutxssB1Pub
	3ImU//4aYNXyFsP9wkUcVY4hbSm5YqU9dsaVj0B/vyVWwUM9UNOB98fcwBcZy/nmxjxaKz6Pqy1
	hDUTq6TKr/Xqf57SR7SVzze1GIh/eG2EsjT/FZlDB8m6T4UBsA3dBlB/WEkKz34UJF12PzQCfwe
	qcjZWWo1Y35teoqw3QnZLhPjfuiZxb/zM7xDv/1W+csTfTTp7PSWEdzZ1vFs+fL9A0AylStZrEz
	/WpUpauuyWNO3Nb+IKwZJI9sl6uQnlY15qbjU7r3h9AcMBQjTZEGQviG1VjmZwaaTukRAkyA==
X-Received: by 2002:a17:907:658d:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c56bf445897mr296706966b.2.1797632241352; Fri, 18 Dec 2026
 14:17:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:17:19 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
In-Reply-To: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
References: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
Date: Fri, 18 Dec 2026 14:17:19 -0800
X-Gm-Features: Aa3M54oiD5-FJnrxHhDtrNOJ5Aj9ubIz_h42QrLAnAKv7Aq7hfe9laJ9GgT0W0E
Message-ID: <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

For credit, my GitHub account is https://github.com/woahwhattheheck.

On Fri, 18 Dec 2026 14:14:06 -0800, tokenjunkielabs@gmail.com wrote:
> The extractor removes hidden directories from the os.walk() directory lis=
t while iterating over it. When two hidden directories are adjacent, removi=
ng the first skips the second. The extractor can then report stale compatib=
le strings from the skipped directory.
>
> Filter the list in place so os.walk() prunes all hidden directories. Expl=
icit file arguments and the existing symlink behavior are unchanged.
>
> Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b30=
. Two recursive CLI cases failed on stock; all five checks passed with the =
patch. The controls cover visible recursion, explicit file input, and direc=
tory symlinks. Python compilation and git apply --check also passed.
>
> Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlinks w=
hen walking tree")
>
> diff --git a/scripts/dtc/dt-extract-compatibles b/scripts/dtc/dt-extract-=
compatibles
> --- a/scripts/dtc/dt-extract-compatibles
> +++ b/scripts/dtc/dt-extract-compatibles
> @@ -98,9 +98,7 @@
>  def glob_without_symlinks(root, glob):
>  	for path, dirs, files in os.walk(root):
>  		# Ignore hidden directories
> -		for d in dirs:
> -			if fnmatch.fnmatch(d, ".*"):
> -				dirs.remove(d)
> +		dirs[:] =3D [d for d in dirs if not d.startswith(".")]
>  		for f in files:
>  			if fnmatch.fnmatch(f, glob):
>  				yield os.path.join(path, f)
