Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628558;
	b=hiPULbO0vZOlFeJ4kIEgBTdeNFhscn4DQvvq2ujFx1e4IbF87Q5HiVTaVRi2QqeUcuE8
	 kQiTcKti1oKC2wjPVutS0M2ebW4g4dvcMXURKV0je2SrLFW0YZgAi/vUkQ8VFfPRdlWid
	 VOdwZjxpx9+t7AoUryxLxt87aOTjkSLxsWYYj6X4GTXQlnDBOuxJFyB1PVOgGFDpjA6/u
	 9OhLLLcYN1k3YdNOGE6y3/mzNS+Bj1qvzqUGl5GuDa+bvJkMcD8uR01xw4jQFS2h02cB9
	 Do1IaK46iG01mitprNs7TKzZ/ObdjTsE1Nc+5UgZFwbqcy3n6CWxAhMjL9j3K1zD1vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
	b=PUVCkEjH9BfPETCHX810ReRTqzDYQfx0/hI5dMjdaRKHcPVrTDd8evTNZc4b1hlSlNf/
	 RTxr95KeArC5GG+KGtXiyimqQ+uLXh5UZxWDV4QmdTf3028ycIwgEla2I7oUMxefFlgFt
	 nftq5qYdtTZ6doJThAwvYZ0schMsA0C4XRmRU0r/XzGE3lc0mEs5UgYM/V3/JExTdrQQF
	 a39eUz4o3+54mUc9Cbk/VDJC8Y3rmmOrR6U6TYWGIuh8Ugi143qQyVtDodciMHYe+e2UZ
	 J2neisB070NqYhI6qIqx99P46GAKdJ6Kuc16Q33WtBXNEt6NhnrBR3cbcsAasMGlK2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UboXDazc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7010606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 11:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7010606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UboXDazc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4961499b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 03:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628557; cv=none;
        d=google.com; s=arc-20260327;
        b=rOlXzgQdfgbXedFyCLXw4rcOneQO/CafdPuI4JrFWO2R0fUS9RjRi+LW4rItS3U8s0
         c1BT5Zj/T03Z2gG0ioYEXTYNMUw/xuE06MtqZCfTREM5a1r7GpbgV4tnqgZJ5L2tnS3r
         Y0unuT4uBLqZZ0Evc/4Vu826u5+Cgx3BRojy+VS6bhxdw1OIdSEjGKFNomLUIesyTy8c
         2n+FP/igDMEIQcTr73j4606c0f3kwxMsZfNTOKINopM9ii9bmvKgv7rW88oE7UK8XjDZ
         n16GKxDZt6hd5hRJ6EFpW1nwit9vc/WTqO/gKJsjX1scEtTrsefT+/xlZuDJbRa6m9mG
         j24w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=mInTKOVlYARtKdoR8YU7e2kLxDGDGXqkDDxhtB3mc10B/H1davnmeODFJ7AKcui++q
         pSKtWtTYAcFPBBGtIXW9AYpAAJduzPvI2aWNyvjnZIhpYOW44sKpzFT0c1k5Z85YVSi0
         cXJsWGi/flAHmU3nJqDy6Oy7yrtZ1C339BGI5csxUWntbl3XWFa5KMPq07Ov9HGkJvqp
         asLYqaBgAGztC0qkTfcbobgNjnu98S2MMoCvGweD65MHiwxTA7caT2ElMCo8VcSQWpb5
         Pu6N4sCrdGGbV5WmAFyeQTr7O57cZ2+QB7qfDJanREOqjmfUsoMo80UetF5lYB2QbKw8
         XqgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628557; x=1799233357; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=UboXDazcQxnJKh3JbMWKLdKNJf93g/sEfi+zUKVtdcNtyS/jIkOK39O4SBdHe+mX/m
         bziufLvk6lV/mMJJ1dTJgjeMcUjYvdanFK5XufYNsXQl1CkAhmiv+9jnlZCafiKKNmrv
         3qHH9jumB1BNn6cHS/zVPxfmNRGu4k4rAwG9yOFj1L7wCKDedFC5QVkL9GaC1WA2i3D/
         N80fB0WvJxxV90tC/OhTVYmwj/7XGtSxRx8uS8rewS6zLKGYrDpKLfi+YWFvF5DJyuh7
         +Iu5h8ToxB3jE7dTXS9nLXsur4Dj/0g1MPs6Fvyjo1Z9ztuGB3AKnhsYJhJiFnne6kc7
         d2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628557; x=1799233357;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ipq5ZJ78wx+PXvgwt8V/5Cn0sQ2qwPzupoZde/DLuQ4=;
        b=oygUqgjGR18WOdhz7y+kqrJK1c70JvWUN9cfAFXn6PcZLdoel3AM/zDxQlzYKPkExM
         GOYlSEVc+u63tQOEEg+kGHSJhbWI2CtR3ltbpHTdyAH3wqxKxP3d0FYwgCsTgyFdKPDj
         +fKzBv6PwJBh0sWMWD482NH4DqA8JCdBxfrK1EVfP4++2dQE6kVnBV0RabIBynkBssa/
         aDRnNxIiujcXKrmCgSsM2iOWypsaMwrUS6zQ0k6pXGZGYAw5KWf+DzuBroi6iJLgtTem
         QJ3DB3tmxkZ23bqYaLuFGKLuQd2ruyMKrJE9P1LgEEDu9pDb8X1CXFsJZ2FpvGEa/OYC
         Uo+Q==
X-Gm-Message-State: AB4q+uHCJlIbXFh8ujrd4j17KOv/+Q16M3iZNgv8AwWIlldKIsWyHNd8
	rM+MwG970v2g8qZO8X5K+UPTk/fjRY78kg6PdPaxcHy7XvZzsqNMJhy7eg0dmvmpn5T+w7jjH0f
	8FVQQ47zy9F8mRFixf/qxIyrI9UTAzKo=
X-Gm-Gg: AZFdTZdYnTymaUMCmhvvzLcR8Uk7Nt2t9cQJCaiWaETGOrwHms+cz2DVX46dLAcoPjU
	z70Du+VJ+lxoohQcMGeKhNpCD9yFUeDcpfrktH6x17Me79pW9nSX5Fm1N/oDwtrecuk3LoqzP97
	HVmcwFau39jyUdOmYhqAyeLSOVFGgEEsxSISfSjX8U53sM5q+q5TiVbLAyl6t+CYKf7WqGK0H/f
	tv7ROeTPx6OlwlPdTOXPHOBxXrHvSjKxJbzksqS9/AOiwI2tXiaYpNJqOGDMuvOXcuxHeF0+xmD
	Alr3qcXQD3RJdev00SHzRRYp15MwjZqlhEZZIkfGt9rNTesy7afvyPWlDMK3Adwl7z12R8sIa4i
	Nv/t2dcQmvQmgEP45wemA+Z1asmRygbC0vjNFbyVqqUMSXF32DYTnGMKVelb1NxFjY0hIYdYqV/
	oeqKHxnJ7AZm0FiFVeguyrDaTHdZoCAp4YzckG9qx3Z0AqXkiq5P9m2Zia5uCNaEEfAOJVrA==
X-Received: by 2002:a05:6a00:c810:b0:8f2:e863:899e with SMTP id
 d2e1a72fcca58-8f2e8638c7emr1959090b3a.12.1798628556934; Wed, 30 Dec 2026
 03:02:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
 <20261230095312.164558-2-phucduc.bui@gmail.com> <sashiko-outbox-292665@kernel.org>
In-Reply-To: <sashiko-outbox-292665@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 30 Dec 2026 18:02:24 +0700
X-Gm-Features: Aa3M54phU9pv_xX9yFcyZaC5XgXysFylEXyr4ekIm-XYpNeEL8YXtrVSpJt2ASw
Message-ID: <CAABR9nFKXv9-Xb_6d1O0OVFmjBdk-VPsebt485+1oyLGJt=gQw@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency
 from Sige5
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Commit "ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode" later
> in this series fixes es8328_set_sysclk(), so ordering it before this DTS
> patch would preserve bisectability and avoid merging or backporting this
> change without the codec fix.
>

Thanks for catching this! I'll reorder the patches in v2 to apply the
es8328 codec fix before this DTS change to preserve bisectability.
