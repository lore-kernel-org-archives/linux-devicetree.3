Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451047;
	b=wkh9Ll9zTVP0qDRvcLQrPGqIuKf8hKYBzDRjR8inr+yvAsnxHIXVKmMxlIUR5O98mlml
	 FSOVzp9UgUARCKC0rGrovVukn18/+zG2lwmeYqthKuQq7leuvxm+9RFzCrAIZOm93S/3d
	 /XQZMF5/2HUtnLAA4Eui33hPSYSIgBtVASBFXr4pR4DPeGNAo3NIgroUHK7f6FqUnEZ34
	 hJuDdpuBzor52Jpi7dPmW5xdVHLZrlKksioC+rzls6hmnpJv1TCYOD7Y4JmfGuCaYZtCb
	 uGbSylxTLbz57g1PY18KRpJJsWekpY4M4FwFWkcLXkfVSogfIIux6KAwqTIhoqzlhAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
	b=r/bDpBsO6NY+MSSWmJjKyeT4iNwN0dQLfROgreyDF1EwHsTrqhu3g3cGUjZojP1lTDjk
	 sRk7KyHcwEe7SF7OVsOzMSRBQ736xqZks0BIWmeMIU+PgHiA72yP7Xsfjjax2qXmqdz0A
	 qGC5wrzdgAq5Wo3bzEqF+WwQTgdd4mAuW1/YJ84zXQF0NlXbR4yspSrMloR1jvTKM4eVG
	 AbGniiOjsQeZ7NPAjbveV+TfK62nWt/wZKPzVO1JUkhZddkucEjL6M/jYKUK45iYP3Wcz
	 hfhsGy76ezJU4Ac7f1Ipy4hoeZrju9WEgoh62XbbE4xMKiT6+pIQSmup89THIPvJOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA09606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA09606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso46174465e9.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451045; x=1799055845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=Rqk3shHkkfducgqO3OuthjGcnzYUSaFLffqdPGgdXYQ/3pI2LztcfR4cU2Ax5jXVCQ
         xJlIH/wr5E2La52DxTZ2K28btALzkr+6aIj6914yk+C+TLLntVfUvgtbHmmDzZxHQADt
         gWg1OxEztA99XzRRjeubN6iBohz3HyxTK/PM2uVLEX5sETKjDI1LRhLnMRXP2jkF1ATQ
         YjcuQJAzBI1KOWdXZgxABCi/+ChRZ0nAEJWbI4adZIuWtZS9EbccycvkKyfCKKvOj52b
         JT/QUSXCafskDhowbG478h34EAbo7djrYQ8fWvj1oh956MPlCIhXjXX5yznfhpKJyGGB
         0h1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451045; x=1799055845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=qm3GZ4VRTJ/3UGBXPNjl7kTfz8p7WmFmQqMYSdWckuC6dS+vd6+wNUc0LcNO5n5pi3
         Soy/frSq+w9FdM/GqHye94LjBTqQrfe8xByeHgkjUfD66DEKeeIKlg6D9FCRnEE4L+fu
         iUSTfUN7BVbc27MuoWpaCxk/1IhYUOf1s1C+D1YRpdZ7amirQDkMNwva6ulAx8hwVBNM
         9g6Tg2jwtIW/tKCC4Px3BeyS1IWicHrkRSjVordAn4+yAIT9qT1Hi+RG0DZ+L/lNShYf
         q3QjNfpZG+Nbf1qWF7qmXYS0nUfFPTncKTkIypW3KGYBQab7iO1m6Q6fUf7oOmfzigWK
         G05Q==
X-Forwarded-Encrypted: i=1; AL+hErFiukt2F8XpfIQF1v5c5yqb5xSzJk8fDYEEH2p89rYRRr6cIcczd5ok4f3WCkU7dEPR7cpGvYH9wS/S@vger.kernel.org
X-Gm-Message-State: AB4q+uFySZUwMR0P+vFYNMtmOwTsqDHmq3Xi//Q4QyuaLtCbF0xcFS6s
	7BEHl7/wTKljLXP9kjJLnQdhqp+IZKSCIubRmT6BW4hA+JZeqgVzD3qTDZ2hRiAgDAw=
X-Gm-Gg: AZFdTZdhVE11nLNVjAbqXDWYm8NjObeLmMgs5r2r9suiEP7JOTs7OnsJGDr2HJkaKoj
	UdLuxJN3MtTPGsEtW1AclCG6st1wE+oPNQaAONhbQjeLy7t64M/g9faiBM9/jgkq2Koi5Umwj8F
	/XhmaYlcVv36UOYUrHP3hjWeV/BcvEoalF2eNrKhQRUwXmgmlYuxH/QBlQoZ7Z6FM9gJyR+ASeq
	DgS5/Pj+CGle3O9CSJCq6mkRCbXcJZCkpTmX7dBcfHqLzmi1i2eaGlZnmb/Dfev9evvbhUd1MpB
	v4dL/kWw3U/fZaPbPqcLQV1muNdkrUonHlPl7SfyPnbVvc6TESkC4mMWiOwDHUQtQvLPjzMVNty
	pFYbSEalgNJNqMuJd7HtGYJLbV4sfL0behTsJA3aCbd4HzNKDXpAqQ9xoGWSLN69yIA/PGqbpEB
	K3xlnaeh7Po2XC6qod3kl8ENT4lMYxSc14iH2XNRPgrZkF88kipPfzLUUqnEj+RA8fqrUXXUOZF
	b4lal30BsS6G2Ih0h/VEw98zWJyYQaGexkh5BewCxqLShA9m6RGm8cTxbp+JIXH4Y/tWgP6OpIy
	Fcy2+luzGDqxgd8827+Or3HSByjMpQO/ZiAUH1zxJNKuVwexyKvGBpbPJXh/cUJRQ3BT/9Lm39R
	qwA==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr311274375e9.18.1798451044606;
        Mon, 28 Dec 2026 01:44:04 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm540522925e9.1.2026.12.28.01.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:44:03 -0800 (PST)
Date: Mon, 28 Dec 2026 10:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Adrian Nguyen <thenguyen1024@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Casey Connolly <casey.connolly@linaro.org>
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
Message-ID: <azIud9Ccb2UKJh0f@monoceros>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
 <20261226123826.63923-3-thenguyen1024@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="p5mlxbs4z4f2fktr"
Content-Disposition: inline
In-Reply-To: <20261226123826.63923-3-thenguyen1024@gmail.com>


--p5mlxbs4z4f2fktr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
MIME-Version: 1.0

Hello,

On Sat, Dec 26, 2026 at 07:38:26PM +0700, Adrian Nguyen wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. All the *_device_id
you're using here are already provided by <linux/i2c.h> with less build
dependencies.

Thanks
Uwe

--p5mlxbs4z4f2fktr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyL18ACgkQj4D7WH0S
/k6t1AgApeGGLBffEC6zLJrKbx1lp1kRZpFpS0PW2JIksMu8/Zi6MU6VDGMm0dnE
wV9nJPFoYmy7kGcJ+oWwV8vTlLS9f0VtvvhBcPqeqWMBIe8X7p0pkdYjYVsREsEY
GVjk/aN5YdAlfgftJgDAkUPCOwdMHj3BZsIrYaSZfDY8/5p3HArjj7y/faGsdX5K
xpl/t+Vv+hMFw8rDJviqHH5mbRrbcD+IWHDE9Ql4h+By3D8TacrAazyMdXJVoe//
2g1ihx5tyUsxqN7ruAkfu921N6cmamsmmPGGMCGphcwi2Z6sA1LO2KGwH6kereoV
9B36JhhiUzMI630mDes8ZuoObO73pA==
=72Vl
-----END PGP SIGNATURE-----

--p5mlxbs4z4f2fktr--
