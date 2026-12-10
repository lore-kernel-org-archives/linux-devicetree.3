Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796937455;
	b=wmIR0vHqHHTE1e9jS4/j8EL1IqgrQ/ywPvxpMynLTne7Q5Q+JLDG0KQ65d53ENZu6vuK
	 /+V0eiUXk5kex+GbuywLX6YUpnSSQsicjjusc6MVekzRQuRHIMMFYscXhqxe0qGskHXbJ
	 Lwk6b74nj4TeMvUyILjgmnjztauL0RNDjsL9awn3zp465p/LVfXjHEWPceX68RV5B2L8F
	 73vj+A8sQ9edckO/rwmo1maxZgpngubP25lfWIXa2boG85mAl8ocYTUIl1+1RpeNjksIG
	 n3nVHy6hImNbD2ijZ2g60vtGs1k3JJ1lmZjRen28hOFnWIJO/Fb2GmkAiwazMZLt9Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
	b=uSLrLWn0+SSx2q24asCOJyMumllU+VIussxocJ5xzQhG1m/3X5zMzq8RuQ7/B5APXWBb
	 jmiLDNLQwX4J355ukqj8mFpiEsAbP90nbP60KT4cNLiZFdPOe9Pg+gQgkMwJ6GeYzlpGl
	 fUBKLBrdabNj/mhIhIhGWO3uS4DGQWsmNqmbygMjSpxs5C1oUCNmbZEmEeDNMPPd0UK1E
	 GODAnpT1O3b+AnlqH4B7epjp2LpBEnAhWUIMH+XYyn4NTKaPQOeQz3WiUm8bvJiGjPn0Q
	 7G9z9gwoqhe/TEUmR8TBXGzooHQtXWDa4DZm8zGmzOsPUx391qqhcY/nATbsJeJQFnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971C2606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV39e6Mo
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so12947a12.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937453; cv=none;
        d=google.com; s=arc-20260327;
        b=dnBuGO6pkVjtCnWDaWSj4aOq7daVssFlFU8PbowMZ4FmvMZbjou0+/wn8ywxzZ+Yn3
         PK2wxafCzPNb9g7lZ7jLnxf4eaBEqCC5W98FxyaYoxa02pDSyLbv4GPsa5gHNqHnRa3s
         EZLdtzXt+wJtxtMhzaTMcQKcdH4SwJ8OQiVYkAwKKPzXKQ5aeh4JPG0OCLHndygwD4Y8
         FPw3spKDpgEchuwU6pTMm2CBJdRE6w93RVihPGOTwMEFMxNIO3k5HboswxUXgIePmmRy
         cqEaEraiDBqDOg7ynep7Oe1qPPvJPwMk/ygCtQUqbdnZXCoutH/0abni8PgIrkxOlnHC
         Qwnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        fh=0kZc3k4NExL5xe0syoHIn0N8466Tv6BAAtghn3B17PU=;
        b=DojCqYjGSL99dYoJz9QZjk3YnNgh2iQUOYqJCyeWPjTrenlO149qexl9JjDu1m4v6L
         sTSDQR8dCp+dvc2Ig/UgRwrdATkb02E9XKrUJmGiZDJJVJPy2MZQb+AJ9byhHyLxeGP2
         XlZiCtqhYxgB+BBQDJ1wZNiL3o3qgLUXpLnQThUgdU7TDR7jo9i6we0Tfb77P6gzqyIK
         g4RicFmL0hIwsLPpmlIr+g0Ek75OpJcjLczcwhMqojokBnSI4eXZGXR2woNEq6YlQl/k
         C1CWvyjZgYaGuWI+gEIIdynIfXphEWKFLK3K3Cqs81ze7OOj3nvp2W31GnEta/7eQYp4
         hpsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937453; x=1797542253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=BV39e6ModTZAexjldRpSY8oR6XxojemLVKAM4aYm6vt7DFpF2t625KLPD51dfa5gAr
         6GUkhuEjF3qaKOxDVJnRKkCZ4zptpAok2m9uwfp9zP5MwURr1mJLXQS8REZ4GjySwqD2
         xnHoUNDQlM7zbTr8No6lklVAXjVJBOaDLQqZAViRwe7i5Gp5oX8ADBdAxzPaFh8QccMQ
         ioNlDTSPYOnzxumsC3AHHJzBZ+eABnbcfCWcV5A+3R7IG2No984xXPbXOCHg4SgBGtpV
         WOhi1yTcPhe/qy5ITjVP9R2glJlcdGgNaorSIaXWWi1dJEBTJLjwryBf+X9YUT2uXzGx
         CZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937453; x=1797542253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKbzekKRvgh3uIqqBXz6xmjeQd806RRMXf0ysScjaiM=;
        b=eZAaq+GjOWw7iEwpVkz2qXO4/+n8M8AgZVG9C93S4jCtx2zsAGaOYKn41TiiZL08jF
         FL9Z4MOOnuEBfmWIJ6vW/GOgzZmE9UuPIs/6pn6e0OqpOlB+sndJrOLlfe3QpMMtWFO6
         IhRV9C65MwT7/E+cBWjyGNuJVXE647O9a+8xL0HuH1MRtPxccW38TalV1+wrUwbfdW3Y
         firgKdS6xdeatBIHTjY+K2Arjn/xMTX1OIrnqumXbOefkK0xzosS/PwaM0YvnXiavW9f
         sNJgTrTu+E1SJuqeB6yugreeIkLdWDWqbrxF83Q3PY5k55j8Bq6YucY3r48M36zu7PNy
         CNUQ==
X-Forwarded-Encrypted: i=1; AL+hErER7OK8DPJvqtO3WvXuwl4YNhGmL/dLNwZBjZ4aUSb7yomDz/B2o58unDzG5STPv2suHwAnJ3wE5i47@vger.kernel.org
X-Gm-Message-State: AB4q+uH4BzfQKpcgl+JO385/UieZ36QodRLihkMkKd/I2KG2E0VSETeA
	myZLXsvKdGhju+nNzDkzVq0ZVTNLXbBXUS5v4krDwwswdKUlSU1d9yN2fls9tV1FOH8cKt/Yt4j
	1EGSa0U0hgyOyfhov+9R3ODl2znXRss0=
X-Gm-Gg: AZFdTZeYL80vwFmyxIZQk02wf7mw2qRl+vqSxcRFQEYa2LlvTD2cn2aJgSnTBHH99Ue
	lubPXq5zX05XtpE52G/5WjiutNikDAU4B/9/8cH1eNngfVvAVpBGtRJVbAE3BGLYlnPVFZCQKuc
	4AEH1t1vIauePEq+syJoYXKRtl8CXf9lq8Hd2/rRpXkaEKmuXL0OwxhMm/fjsYMG2BhE2ycMt2m
	9SF9nVVuTj60GgS1NBk3lF8XAqssXhj6P3nNpGS9YtIVz5WRYmfqXCYnwKUDdViPsfhBlnzrfWY
	vpaPwye+J80kR8zZOYAGuZwmAzSOEThAezM7qFV0LGIAS1yAlukFYu6QeMm0+mrQu9V48B7eAT6
	7RCak7QVH4yH/MnvMmZd/JRF1MMe3eZ1IvHyAx4sI/vbdMDO1bp3U90lr2PW26d4wopC//rIP3T
	8DBv+PqNi9OPJ68vP6
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr31720366b.1.1796937452775; Thu, 10 Dec 2026
 13:17:32 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org> <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
 <axrLBxGFoF-rYBc6@p14s>
In-Reply-To: <axrLBxGFoF-rYBc6@p14s>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:47:20 +0530
X-Gm-Features: Aa3M54rUrAibq50omlLto1BTOIJ6ti9buDZiwt6udR17_8paKv3jgZLglYKFqt4
Message-ID: <CAOWyW_4hF7LyrHKKk3_xcJarzQpLHaXviFH+sxzNHwvOVSBv2g@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, 
	goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:23=E2=80=AFPM Mathieu Poirier
<mathieu.poirier@linaro.org> wrote:
>
> On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> > On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.=
org> wrote:
> > >
> > >
> > > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > > Convert TI Keystone DSP remoteproc binding from legacy text format =
to DT
> > > > schema. No functional changes are introduced during conversion.
> > > >
> > > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > > ---
> > > > Changes in v2:
> > > > - Removed unnecessary refferences.
> > > > - Rebased to latest mainline.
> > > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-=
v1-1-41f7f078b44e@gmail.com
> > > > ---
> > > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------=
------------
> > > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++=
+++++
> > > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > > >
> > >
> > > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> > Hi,
> > Gentle ping on this patch, Rob has already reviewed the patch. I just w=
anted to
> > check if this is good to merge.
> >
>
> It no longer applies to rproc-next due to this commit:
>
> 210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to D=
T schema
>
> Please rebase and I'll pick up your patch.
sure, thanks.
>
> > thanks,
> > bhargav
