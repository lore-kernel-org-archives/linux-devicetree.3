Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990921;
	b=D6IrFdrJHYQ4sh8pkXidFXJbhkQaq6wi0TMLMLlX6i5S+NMcD+caZdAbXmFYpbGsv87L
	 uIQOwyH6Hfw62Jp1B4uzmxPBwkfjjRso1gd4LQVv06M7BfDLdYOdXoy1sItY96NLdxVjA
	 cv+0cHBdXLZYK1mN8mPAW12ESJPGhLwXF7tAwRORbXUHl67ABphpeR3tY6VBU+3yDZ558
	 Rr4yktuThazNZk+CArUw8xTjpASuTlyxCS6iTW5E+OGGM83Stg3z1mxaUjsUSLTxnGBvt
	 jOz734ASltxHyvhewpmbBtn6QdUXFIzyOUuATkns01jI/dcU8UWUn1kYdQ74tvuTuGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
	b=GYoDXxOzFm7gQjJjBy76uE3ivls2/fN3gEzNcYkFtDu5PwnJhYDKWP9HVckuFjFhT/rN
	 tJxHwI2W76q6UUDDAsXDtT8NKxNrLSEI5kH06k1awGTdks692t9l05HxYJp9CwXwTnE1s
	 1WrJtYTPq04gQIncnSpzTm/NZ48PsgoSLA15z0MMD1Ax1i6M7vENLbaauRUqVUNEGDTaA
	 At4I5/ZFH10QZtVWmx64Gug3L+LUDJOYK8xHiHzubKMDyMOPe6dEn6aEHJrOlD2xR/S5a
	 U0/1GuSwdoy/4RMWO9q+GMDAGCunWdR0MMg+A+cXrqaXz++tpGAhjrzk1ZckWRNuhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE9A606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE9A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E5Hav4iB
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2160836a12.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797990915; x=1798595715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=E5Hav4iBHcjyiPL1W0DvkxwyaETsc2v5vUJPn3l/pzxHY/7/SWHk3q6Dvoe+u58uA6
         OI737ELqVrrr5S+vMBI9f/u2TyWFIx4TG2QvVIZvcyijXACHoEqRxFTip3XseKRMGYUV
         ELEM2BpGDb5g0+SNXgp2+gjvpqAlSNong9Ztp1GqYPhTgiSyaurOXh/BFx1/RELKC6Tu
         mHLMhDsllqtlpXLQt0FskLDS0jO15q/9+LUu4mq6nUbEsmckd7ipLU5bp8qeD9eTsnq/
         tPXFhY2Rg2djImkrVoDys8EAT0iyF1pJgmsgvmFLk2KJdxLUBSwGk0eJ1pWo00Zk7SdJ
         lrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990915; x=1798595715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IPvFtSDq4XaeOcAh7YYmbFz+HObNQzu2X06XIVBIjQ=;
        b=YCQ9M5MwjxvYZuiNrNhGhNFGGO3aqw94uGiVrUB2uf+gJXADoJsYDBbhnNnsJ3QQbH
         oD2bQmqyR5H+fa6yL9WIxEbTV2Funm2WAD0C7I9+m4jikqhOl4ETxls1bPrgJ7WKrPx/
         fNytFBBn8L9w0jrouEXzjJnLDPRi6+vVp9Z2qtPAuaf4xRti/tOKskkphyY03n8W1AxK
         wCtjJdvSBn7U08qtRgI1zWELBDax3r0qtr52gi+Zdwig7Yk89VLZ62yj/nkzkhqGkSfD
         c5o8vQ2Kmhj944QL32rOaN6kkby6VX4MNKz1eChXOjtnZLru5Uipb9BUouI/Sp9XEzsb
         z6KQ==
X-Forwarded-Encrypted: i=1; AL+hErHGmBmDu8gB4eK4K2dIPQK4NNruGF9GJpDib0/Krfpn9bwXCnAfxDuYBIYNgKI7w4J+RrHkyC6KN9BD@vger.kernel.org
X-Gm-Message-State: AB4q+uF4K2U8FaRhs9kEHneZ2waHLipJzHdt+Dw/JcY2ZTaAWaCLw2XZ
	U31Vaq3FPbuiAGuOq4WwAlu+0JCIQrovCX1vqY/llGQpK/+VLCkfajmdCHNbA25HgA==
X-Gm-Gg: AZFdTZc7NKYXjbsoytxWV7f3wUFwoqk6WrXbplfNDyXdZfTNN0V5a7B4FBdH41LOwRY
	bMCsm/plq3FTvQq3rx1QMWu1YKazTYv7NROv8Ti4O3KsIheXm7CFEV+saqipap/y4vJsFaAGMK5
	VbcILMIch81gHk/1r0EKofP4FkfejsJvOMyH5CecpA2xWpqDkDSZlDZpBJmLLa2m3A/o/OG7gXX
	qfmTiMo6+pqBYN9ukHCvlOBObo7UuOs5Vu/PUUo869ad4YcZjCEz/c6Y/ZMKyULk93p63c+/6RU
	VmiFMFEi8WAkQjmgP6QMIz3KuCumbiauyTDvD55GK94YtUNL7Bhe7AEZEdsfkrUliJohOUfmJk+
	tYKZaokmDI2URccXqUGvJTQffowLIdZmdRgKFsV31DzK8CzovXzK53RXqRfswSDnbAa6ZrDS4H8
	gryRzK4ZtH5FxwhiJiqnKA4iNbkS/BsfhguQPL51cT+ycUleJRikcJVwAsz5U6xS/dsQsXsftB/
	UYeRKDxP+OyCnks2Gl+X2jMplq2sRsxXYmsErBB3UKIQ8onMuOO+XDXRneLM9L8fLf93Saxzq5C
	z+7hcjZMWtDguEbql/vu+emoLs8hhaor+wColbwdzx4F+zOwo97bHtZ9hGvk6UA6WrXbXGqWohJ
	Y+jbuGXalKmqIwRlAwPuFecj/WB1gVbZ6RClLemRG1BNkFzu4Y4mTvNH7iGYIzUUAilW6AByYQx
	c8D+tadwH7G06pJ3ThJXbR8a/eaIPNzKgrvLLDUynxPHi5heXHekOTCwxborW0Bv6Fy91YdF02Y
	+c/WIwi98f+VATtPLpQBDzJxV7LmOE/Br7ojmNi1JuiYltrDbLoQaYNreNWVqVfz/ByaZ4LQCrE
	qtOAIwCvynzoRPJnmGx+NIsrVOVublBZyD4qMBUhlAX4jP5OcnhOhQg=
X-Received: by 2002:a05:6402:2422:b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6d2ff301f01mr2544620a12.20.1797990914566;
        Tue, 22 Dec 2026 17:55:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm1712849a12.27.2026.12.22.17.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:55:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:55:11 +0100
Message-ID: <20261223015511.2732928-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223010715.2061076-1-julius@bairaktaris.de>
References: <20261223010715.2061076-1-julius@bairaktaris.de>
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

On Wed, 23 Dec 2026 02:07:15 +0100, Julius Bairaktaris wrote:
> +  reg:
> +    maxItems: 2

Please skip this version. Sashiko is right that it rejects valid QCS404
nodes: the driver uses "rmb" and wcss_aon_reset only on IPQ8074. v4
describes registers and resets per SoC, requires interrupts instead of
interrupts-extended, rejects cx-supply on IPQ8074, corrects the TCSR
description, puts the clocks before the interrupts and adds an example.

Julius
