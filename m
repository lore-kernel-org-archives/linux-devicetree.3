Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797201345;
	b=fndcmEjh9vzACyM03U2mj9YgH6X3KrmrFirDUWdu9I8rxZu8R3UA/QpBt70gKCnY7P5J
	 ROXpbO+bzBplKPmaDYITYGEYhmsEW2yRjQb1zpl+vC+Wyh9GojPHNpH/6QUm5nhTPzOhH
	 Nz4Imi8HqsxWJOrNpcRZ+K8+3TWGK4ueYHHmrR3wfMWkKqTG8i1Nj2VdkcIwwl5LQVXN2
	 kPi3+joDlfi/XUpGWueINuBBl/fj4HsHLeysOCfuz9dpkuW0j/rZLGoQ5T1y4/1D9kPFc
	 VID1UOIdajiuzxG1S5Ka/YtkH9HVCkIrY6QxT5jNC8dV+v/pzBQ26FqEiE9+MBmXn2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
	b=WmFsL121vojHdIOWQkwiBQABNVbANeF5f15Br3n1FhTwQ+PCjclUZ6GWOWNFM7bKKd68
	 ScsD0XHW5o+J+lmb/ZAecBbYdG6SrCvlkptqXQmFe4upTEv/lTShgexHE00O0oyijBX9w
	 v6wF3GUE3HXcPlGlnYsseUXfw1jSRIorZ9duk3lrDE+yvuGO90g3uMlgmCiRzigbriukp
	 aT1fPK2rMyuD7EasEBg+O+plyxjDcF4bg/Mp849IsOHuCcq9e2rEPull3nH4C+EsZswnM
	 4GWMF+uz6TjxWIMXGnkKd+Bi7Gt8NMr9xLQLgC5wyAtSW3pw7SJSRpG9KjlbSYh5UcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCCIMlDe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D8B606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCCIMlDe
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6767d92cde6so2785849d50.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:35:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797201344; cv=none;
        d=google.com; s=arc-20260327;
        b=MJognRKohC3QAgDuOJQLDSHJtFBJI6jLrojlK8SLcssNkOTYoHsEQQXlHJPvetuO7i
         mPnztcpUIsDsd5WscMfeAOBaMRUF4Zr3Zbn23Gl75qcf9ox8x4G1o+A2li/978JOskHe
         XN3Xi2g2BdnLpytyzEyZY79wc1TajeDljPawbvmsURBXJMW+TqL/LThFNPSlodsfaXpc
         cIPfXcwZH5It3/M3TUxXkGqEM+YhFExMpgKMFCsClPYMxUtwWXLmrRTOYeerEmlzaOpP
         CnGqhXLdklAoxqNbPKvG6EFKgbGgclxlBO7SH1rQrgPlaw9dIdidy6co/ER4N1N4OXsb
         I3Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        fh=61pEyRGQWXdvwLxGcvwPuxSBCWmwHbm7ldu48yIiSE0=;
        b=Ou5znkq8Db01z+FD0v1aqjvuaglbglXmwR3uJRuA7N2ch+uVJA+V6aRNxh3WQk7Vn3
         ci6uBzNyW+BsCTMAWD5GM09bXgQcu5datBn4AaLjoeFtpXU54YQhU4HGS55zaI3iNS6c
         /czkpuL1gtTAbfSvp4Dn7m3iphwD1K/8yDdI19/8dsOZmU1yj4BDjVsiDJV0CgLzyuTF
         jspLo0j/074uuVQQL+ciKzAKOx6Taldr6awzPB+U/jzklONj6/8087u1HkJkwBuIJojb
         vLVOPdGAOz0Mb6jKWO2sJWeqw8S+cIhtqTsgiCi0IFOwLt7O5Z2tQSstGASD/9ZeEpBU
         50kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201344; x=1797806144; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=uCCIMlDeDCr31zKB4l6J4HowREItsesH5wWTCKvEiCzBTBXxt35yAR+IB4pALehGTn
         II8bklXMXUR+2CsU3ja4MB4fygAPzqZe0FI3a8aVFfehWqNmsQiMRnzkm899NqEAVylz
         li3kL6OwwnFuFvFg3ZyZqAYaB04aPGg6Php2UqnbwOAjUnnYoYlB5WpsEfiueKx906UA
         vaExqa88eKzuGhxMAszK8UkGL5G2yCj/uDXkGerkxaNQo9OIRJrdyhOr7qIbhJibt0kj
         jVNRMpFF8+AAcPAj97MUvhDYHpDz9BQCMtF5CilneWhq6Tcjo7XTHlY1Cte9Sy8F+mR6
         BcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201344; x=1797806144;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=Y9e4WaWvo+RtetJkLQ7VGEd7Gt6bUripBcnh1AHp40VsbiDlFURzczCV2EFEFryAGD
         aGBSR6VF9y8RSICcUZX7yDWMTqkzxHQnF/5voJTIfNKUq7bTU3eLvyxcQPHOrSUfWJ6b
         vn7XLaacXo+8cF1CqxjlBrV3ttNGtWiDg5QBLQYq7+pof7osz2om0ppRgOrIY4iQYsfi
         9FwzaVw3eJq9iYrQrd9RlHdlq3nTD2VdUgVArn2fZZICerIk0NR4q/msHOABHTNGMznr
         fGbD907ov7jsSWOVD57T/P62ajANfFZa3YrWsfjxYYwfCkmRq9/xmr0TttjENIAnueJL
         Omwg==
X-Gm-Message-State: AB4q+uGSJAEx0GGPCV8zvN85LDhjFEC5W98/tVHzmGxNsx2bp/RW/RlN
	zuHnR7wiSZ3E58/3hhTtFVMORH7xonWWnWZ9wpCESbQTVGfvAEqwxyWDnuusjR4roAJQ8EXS9kM
	mCln0ohBPs1T5k41OOSX0kvHM0djLig==
X-Gm-Gg: AZFdTZc2/V9hrIfwwhJ/ScSh0QEJ6HEQ/+SW1OlNDtLAdcme4owUmFUm/eZTyy02Onw
	pdL91exT1oEQOi8kqLEBis8W9jXI5Qt7/3+vU0WJlYNs+MMc6UGWSLTW1njr379sa5NrdA3Lipi
	eiKKT5+thG9OgtzrEcnpVCkSDbv0AU4NA7vG3caUZohvSEjh3JaykJ6bATiMjdgnI/qTMGwkw4B
	sWqAZiu7lBvOzTopiBdpgWfHwlDe24Euu0sGHOqBNmcJkMgvJgcBLR/NRiX4aaiiwzzIu5zYiXW
	3HAw9YhXIWpZyEqBdd/0ALxqjlFYOV3oYq6SDdLIsSd0SOe/xUro/MhAwXy9PFys4fCnwJA5jJo
	7rt/GTH2XA/C4YK8vv76ZcvT8pj9WMUqX0o3gpe8tzICEq0ITfgud7bFhUGuJJFd1ExFMDNBERP
	Abq22/9bgeU4t5Hxb6VA8+n7xyU0cBaEvh4M05
X-Received: by 2002:a05:690e:1202:b0:67d:f1f8:f545 with SMTP id
 956f58d0204a3-68067ddf5f7mr1605764d50.42.1797201344187; Sun, 13 Dec 2026
 14:35:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
 <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com> <sashiko-outbox-267331@kernel.org>
In-Reply-To: <sashiko-outbox-267331@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 13 Dec 2026 16:35:32 -0600
X-Gm-Features: Aa3M54rqg9SwRIGshqf-8_tXmMRuAd4fwyaRQ1HQfzW5wECJH7rVG4CZDLeNdFg
Message-ID: <CANxy8yTe4L3keBzJhgtk8sTNdpaQNJgz417Va702XdmmwuNQDw@mail.gmail.com>
Subject: Re: [PATCH v4 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026 at 09:55:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does omitting an allwinner,sun50i-a100 fallback here prevent cpufreq from
> initializing on the KickPi K5C?
>
> Neither sun50i_cpufreq_match_list in drivers/cpufreq/sun50i-cpufreq-nvmem.c
> nor blocklist in drivers/cpufreq/cpufreq-dt-platdev.c lists
> allwinner,sun50i-a133; both match allwinner,sun50i-a100 instead.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
