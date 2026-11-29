Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975177;
	b=vGxpnxICDiH/7a60pQW8H4eoejCY+yWaXNp4DFX29Vl0eTmFeWERjszQ9nnoIUvBBwKE
	 MABMW6A3oTK77REa+S9vNe+2sl8dkhGmPZS1nTi8Moa19RrKQUcH28G8uhRWqLII59pAn
	 xRd4xzXxupUatb9Kwm55JsEavRyU8dhsX1z6Tp3YjeQvJ5y7uyABIm/a8W8furL3i/7ho
	 5Vv6fMLjXuB6j1o6XgeNVHPIu1HnktyVfbddPLhbzWwv4EVvKP0id7VgpJSWHIo/lbZp+
	 atp0M+lJjyQFfy8O4kfyZH/OFUmRL7DpgFbYjTxEnawk2moXkAzQ7BUQ+5ioGtF0Qwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
	b=fSCNRGUkjmb2tb+5lFTiykxa6oyVppAXq7ZPcSJgobCyO+aE5JtnYREh1Jm2DEgmn/si
	 ykF/dOkNntkC82W1y9PFXH42k32Orx7bYSLOe9YpyPuVREZlDzvPypt/YTXR0z3xwU6oH
	 D/EPw7qv/hDjUE4gRwD4dWCz7Bcz42wkoh+OwiHJoDPu/JkRC8BF0ERo0QgVzXcdbbCFH
	 C7A6Lq1XKdYKVJLixvPm5CY1Ynp/fqi+FKP/00uPVkiDmHiB73Yj5BIR2VuifXcKL/3Gk
	 0uM1ysCsxL2F2xx5HG9Gp0QwSjuZnX4Gpz5f2AtNl5ydWy61YX/9R26612f6/z6DnQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2E606A6A8
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B2E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d427836e9so1257214066b.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795975175; x=1796579975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=aqfN4MpRjjkJAuH3Wty7kJyCzt9stqy3WTBxcvHOvQMCN7rVvb/MKDe85qEopDm/HS
         DPFFw9VbmWT6lTQKKs1UV+VLTk4oGwzxHo6Uf0nR976eLUJ9STTBYKCEbwIDqBN11OPI
         Wen4APDkCzJhOQe2DVU9NdfNetYWsdb+R442iXzdUFi4nRZHhs5wS1JJ8vK9jFBXxL1B
         4g0PH4wWhoZ/QdMbY+/jOvNw6a6NVw6ZWjJedLrZZwLfqdjwJbkNn3XNO/JgyMYY3qlg
         zTwPzOJtraNmzYIhSZrZi5vfs4j+SIJMxjnU68OsZ8Q+9q5vFbMg4nZUHIFjmSrv/t8b
         wwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975175; x=1796579975;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=jUWy+1BF+pCwaehzwdFJhmsy4ESD+pB9TTurkKPPhqLZN3YwDvLUdKAKP7v26M5vdw
         UPrith8nJD/bQ8uzeIcJK5MkMZXCo1wJVolRbUImrBVQkrP3KojqK8Sj2bTerBdgLycb
         QI9WiDwgKhYFpXCJW5nDc+7M/aGzQ7W7D/M7nDEtK3CwMb4wmdyLzZgLXBHp7pZ+zhyk
         SDLutjKdkKHcl3pwx5XGZBNYeAOyUhFFUSSMGkyeddm7QQWk4U/oSVPyVYkNbWzZvgLV
         JgrHJ1aHSMgIwBY/zEALyT5JyFMr14yv6+D20650TmaAmLlHDwsFTEWiA9G+vhYrMqqU
         TRUA==
X-Forwarded-Encrypted: i=1; AL+hErEcmjbyzCD8Ymaiwq+0etbOiLKkvCBa4t0vexBLa+Hq0A9ESOvXU1mVT/HV9sHDmnKhACktF9XjwMU9@vger.kernel.org
X-Gm-Message-State: APuU4Z+L82F4/fAil/pHJ4/ukWvWZXC40oStjVUArz24lQN0JpjHlKYj
	OaPqyZfnSwYtCs4JyGJB+eSMWHUb2jkF7XQvnQniwOa/JWyPNGIu83uDzaM8Uxoa4A==
X-Gm-Gg: AZFdTZe5UTnCwafXPgjcGipw6iq+h01wrILhH9jO4nEUoZ1hlZnqIhiBPJ5ukjIF/Eu
	pooJdZrR8BL2O8IUk0r5oPTILnTikWzWyXgV3/hqW4CsFLQ0UfoXdjz7vXqg99WyrkjI1s72uUe
	09HSRsH3d5/mFf/foU3elF3fHQNiVkPml1ftXwt9mKwjlrXM04nPZ7QL9lNglMxbwKipvfPy+I8
	HBFhclHr62uQ5x+3Cd98kH1q+pleOwI7OW2WmrlG22cQkxN/A3aDRz5xPo6AAgjGY3HMSNffnCv
	G27k+h8Wh7tD9duKnEA82xV7sC1adPO0FOSPpHvBaroj6zDa/9jDubX/+AL6x8yRbMdT/TjP0ct
	LdYU/UQ6TdwIF6/3ld3b4INWXVyGgBu+FOYKkuOYtOtKPBHLocFkpo4ruvNiP+WiHX4jE6u2W33
	tgUZLPjtl3IxLgGzg8aRSruBQAVrLkCz5M+S4UGoE7ue7aPCAzHvwmDTzyoY50oHrax0ckYEsXm
	Sw5PtGU5/8j4RySzknOWIbCiv2x5GXYtVgwUpMRLac2r04JZZELtqRLM40NCnyNdHMhkvcygiVM
	EAJVehcrU+r1aJAoJLj9EZmH+IoOPCgZkOpkbdPswEGAnMLg8HvY3zApX3nIaXYc6PD2it3Hr6w
	KiM95BgpMxADJajmIMdygSGfyyW4DUzZTtaB1GXtwMfDowdqPetO5FR6lMWrvQYh2EC3HDs9qXM
	xIkXRaoQp2o0hQlxJ7FT5Y+IHTErrM6PFuqhhKVBq7tpE1dVf0LKF50Z2B4hULgz6OnsuXQs258
	26iweRYPThdU/eNxyg8zSueMZX5HTvLjujb52doVY4LAK9gKoToa5WzQSX3Y+ryedu691PJBKJA
	68AFsD4coJP0Shc2K+Zg2RfCeq3NpozH0A==
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1791537566b.47.1795975175400;
        Sun, 29 Nov 2026 09:59:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc1b40sm1074624966b.54.2026.11.29.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:59:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Sun, 29 Nov 2026 18:59:33 +0100
Message-ID: <20261129175933.2554643-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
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

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +#define Q6_WAIT_TIMEOUT			(5 * HZ)
[ ... ]
> +	ret = qcom_q6v5_wait_for_start(&wcss->q6, msecs_to_jiffies(Q6_WAIT_TIMEOUT));

Q6_WAIT_TIMEOUT is already in jiffies, and qcom_q6v5_wait_for_start()
hands its argument to wait_for_completion_timeout() as jiffies. Through
msecs_to_jiffies() the wait becomes 5 * HZ milliseconds: 5 s only with
HZ=1000, 0.5 s with HZ=100. qcom_q6v5_wcss.c passes 5 * HZ directly:

	ret = qcom_q6v5_wait_for_start(&wcss->q6v5, 5 * HZ);

so this one can drop the conversion:

	ret = qcom_q6v5_wait_for_start(&wcss->q6, Q6_WAIT_TIMEOUT);

Julius
