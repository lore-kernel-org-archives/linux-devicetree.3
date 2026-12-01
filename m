Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129572;
	b=b2even710r0jtBAlYnf7Hp8eMuVeGiY2Mfh16mEboXqFspGgpe0oBsSl7ghgeontsRyQ
	 v+Z5mgfWYKaawDFU5J1LmzWrCNHGbn12ad4sjvSN1LJYxpGeH3sJCV1vEPCQI4KtUT3US
	 MKEKOEmHL3UwIUxyZHDY0Zx2T8sQM2JCmluM4OXOy7i5OaXjmnZniqutKcSHU4uP6pnys
	 scGkNrqIzQNz+wtBqfzOJEwRa7s5S/r9GWJkQjm70GdNxxdAxty5KeGgu/YbMoUWZTx0i
	 BwPdub9o8Xr4QU97Ph4uUnkXdC859/IzSpp/ldylcHbM1CTjE2o3A+fiJ6OHxLtQLQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
	b=euAPsya7TQ2mNRJ/SDjtTTeVX5Y6r87qXGtVulKLm+bES6aq3hMUA9w5CF+8TrOqu1Ti
	 tX42G0xtsDaaWwpcTYJ03gIGZX7h/fSW49ekWHzXsOc+qHDA4uBbsFYZXeVLt4AZldtc+
	 aMPQ7lRIeywIoZYYNw4inU3fIg9gyjWeyfODMJmRbIYRL7gNNdPNFr6QfXPXReZieOFSu
	 6/iukHlPI/x4VvmCc6Dqw2DcOF6c3om6a1yxYhKRGGy0MiZy1ak1a/4pzGR8KTgVF7xn6
	 RplMWeRwekQ1hM5KP1BvMdLmNpkZ3A4+QMEfMIz6ibtGGgK6N9280cwi7ZZt4bkGGJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFBffdEz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F992606A33F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F992606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFBffdEz
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so162990341cf.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:52:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129571; cv=none;
        d=google.com; s=arc-20260327;
        b=guX3RphOdAcQPmr/XWhEawPisuwFdCeMHAcuuwAC6CQP3OnovWbAC9bgTamwrbnIGq
         FeKM4j3h3/3lEQXSRhQkidkm28nQ/0/JRTw6nCNIN1dO7kj6x1UuTEF6CR0n5iX+o7Fy
         g071GPi9dD3hzzGMzlNaGmY7oOVmXZhDkAl83elv6koHdLfa/7h+Bxccu37v2967l1cy
         57xYt9qWC0aILl8WexAoUsoD8yq237jh1gB6uO1lpMhJ7L/v3LGNfYEY/3Yhj2NlMASl
         MQa/ZJoYSLtdePuVQgAc9DYyYDLDwzRzEdZXdIePO2x9/hPuQGwMytcyttj72+KNsU0O
         59QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        fh=yVaJaoOADq+J2JxjzJU62xTS049zIe7ClKigxtAjkbg=;
        b=Kwlwz5P2U9gtadSS9OCrYX1oAp8YECEmZX0K7pp6GSBSN7mGkWlMxLKPxZJgaarVKi
         kTQcnyj9KeK+zCgXMFEOWrlB+4b8g4egZS/41CelYz5puE4aQtcGVC8VdHj10Dyw1G01
         KC4C6VgInwMN57hjzTtTqKYsatpYnqSiJmurLSQd9paFtlCXhCVOpqhgD0q+94E5D/o0
         9LkV3KVQvrZAJaD1g02or3/ejt1NEHnoWOeaKsgxsMMJV9a+slHPaiBgjfnhllej46oc
         +BVUcQ/2Bszrwvff7H4XNIszlXVl4feDv1TBguurF5rTIKjdokKQOXqDN+yoHiBHFpd/
         3F3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129571; x=1796734371; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        b=VFBffdEzcCEmQghPdtF13d0Vg7f6khp6yuTAssLglVMQ49jiWCXboi0iIWc5VGqwWy
         vFeW5PugwCd01HJXaTgMHg14gddyVXr4K73Ap401IoQb4C9MurlN5iX7hq9LhvVOmsgH
         ycmp+rrHb9pJKXK+hFm8Ty95NBkr2EuQrJwgrQqBIVDGRG/IF89zoy+AuRk+CgEGw+X2
         MiA9iMmnTrd/fL8GrXB92Vt/t/EBXhNwK5fSdUj/9X9aicueHHzqzEfurVIazUAcF4Db
         lBVAoOAzbZ2WHtCKrtLYQWQo+Ld6h5zx44db2HLQKOWHEXkznkacpgJC1nBUVQpOx/gX
         mnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129571; x=1796734371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y2ERGzG9F9l3zQTsVtC6dMIOge6kipj8aEFGmlLR86Y=;
        b=cFmNQR43uXOUks6BjGqSv1vTVAT/tizLT2qjbrPUQ3xJlaWZAGscNJkswo0wbTg6YG
         jAXbA7PNRDxAei9tv0V4zoMl04IBlpp6rY1EoYugXw9VCSVfxj4oKWH58mwHKMrMm6NO
         ZWCC566J0kUY5BsyZjJ4/rfxGvnSrVVBXpTPvbDCfxo4FU6nIp8fRQacSZCd2+mlaZVZ
         ZLU0GDMAEapBHsq03MrWQcDoZRnXRq+22rXF+CGf45hVmtBFcD6nKr3dFIsKiVYikyiq
         bpGFkjk3hLqEQzYb3tHqtGuRxq0MPC3sRAqzVZfUsSEvtfzKvP0cysFkQjKJ5pzt4o1E
         iQOQ==
X-Forwarded-Encrypted: i=1; AL+hErGMKtW8nUKojkp6RNMrTRu/76qywb2PZZj9T4AbvTfEufUS7REA6+KRQEhrn5wZIV939Td/9ox5UEhT@vger.kernel.org
X-Gm-Message-State: APuU4Z/nv8CNR+akvykTnT7fkthdmCDzcHD7pH40v49c9bvu8VpOf1DL
	IIQF+NIvKxtqzXVV7b4wFyS5HLgZgwq1yakoAvy9L1Cz0gd6pkfXBjLxINK2Jnv7qtvosGsWS78
	hTJFLLmgakqP+NFxIuum3eoPfDIvp7Vc=
X-Gm-Gg: AZFdTZcqRb3BkC7cxxWe07cjBH1nbbGsLJ7HPpgmoa+AJj3O7Yy60uF6JcktO0hG7+Z
	gFpD5ZxL0wIbmVCkZkbH9sVE5rUQ2Dk3T5dzq7Pd0uEZFfRZ7RgbJ/NQOI5BdEgvKoqiUmOkyQe
	krV4CA4ay6iv3mboUkOE3A5HXRWcEOHqbFsoDTE8fUYe7GD+uagvpzXrO17Dy7+142Cg/DsL3dm
	TFHKXZYvA5miL2kxLzFkha8I9sNkgEkeC/GHDyNXd/9zILtvdJyxppFgNmO526a9gl/7cOEGuRi
	VeLmKlrYsfdINqX4b/a8hRHOJUa3/IeKo2QjYQtbm78ip39Ub6amZEJlo9NNGZgsw4ixYYKagkJ
	s0mMBpG9D1qoPtSpwDV6v+o5DpIorkyndb58eRmocji1/aoNcnWp6rWUpu8UF
X-Received: by 2002:a05:622a:1f0c:b0:533:8b99:fcd2 with SMTP id
 d75a77b69052e-55d76a182d4mr683179451cf.40.1796129571317; Tue, 01 Dec 2026
 04:52:51 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
In-Reply-To: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Tue, 1 Dec 2026 19:52:39 +0700
X-Gm-Features: Aa3M54q-cBHP386kKQHfRJNH5Z6f_FLD9SuM0rPIErqyb7KBgOdlLiSQoO8UHlQ
Message-ID: <CADA=zOMiL_b=Um75022qghGtfhgY_Y0zm8irDk3cogH0JWZbyA@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] media: i2c: Add Samsung S5K5E8 camera sensor driver
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Tuan,

Thank you for reaching out and for your willingness to
coordinate.

I'm still testing the camera driver on the Xiaomi Mi A1
(tissot) with kernel v7.4.0-rc1 to validate the driver
and its integration before sending the next patch revision.

I'm happy to follow your preferred approach for combining
our work, whether that means rebasing your series onto my
driver or integrating your improvements into a common
implementation.

I'd be glad to collaborate on the integration and testing,
particularly for the MSM8953 platform.

I'm also happy to follow the maintainers' preference on
the common implementation.

Best regards,
Hikmah Gumelar
