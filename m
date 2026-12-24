Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108918;
	b=BhHqi3sc+Ti9GcN/I0auPVCBZWb6iKnFzy7zOH5DFSU0G5doFYD0nfkxflZSW4urk6My
	 WBjaW5HJktcI0P6Ll41TGUhccJ91Fnm3B8yU72XD3gtf3cq/VeEcPveDM/XrwsKWfi3J0
	 fEXRJUcRriRV/v8u0l7vAFv4DemrBU15aRLPj3mqnhM1to6aQT4WpnHLy+ecc/NIKWasS
	 x1+Gu94BCl34f0pJ6+y5Rhvtyu2FO4mJIGf3ADE6kanx+OJ9hanrpfjc6D3bJcvUprwDo
	 XHJpHgzNpKfoxK7fj1yExY/pFF2tbjsUJepTKW25g4AyySM87eiRG149e+kCPrdR7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108918;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+aWPo+mAuleTzFd/xRpm0c5pbVeZWOrf00hn3CtFSXA=;
	b=ZTkvdcbLrExkegKDucnV7l2yeQZcpjGrw1CBbQmLHKAAXPLpc+PG4CM4sUpovtMUlQlA
	 Nw4qYKSZZ58gepQZmp3YJzzxgFdVRKpjYncb9PMx1y99y5MHAnOlB+AYnzi9LmLsMUrrq
	 dkThnUxKueBfXzbNnKuVQNk6n0wyTN2/sXCGfZJHauLwWP9Hjuo8sPB+EQIGyT9ZaTa17
	 1RJQ725rfKQvzcIznTodRhH7vokVRUGA/ZRBpYPVH9zmAUVqifAK+95ko7LgM4ie//M1X
	 5BWcRqiTtuiVqw/Z3cerVW5wiKQ0sQq0b8pCl9/qm3JI7U7z/ALZ2GJmhtJXEbFjdxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GfZnXOmg;
	arc=none smtp.remote-ip=95.215.58.209
Received: from out-209.mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4FC606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GfZnXOmg
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tX6WoxELkiFKUvyHHA0R2qu3ZwOXlRzTwYc0tbuJMAY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798108915; v=1; x=1798713715;
 b=GfZnXOmgCHU7PnVpdq3JhoF2gzhPBfmDuMBXq5fHe2mhnkDfYnr3+jtCUSIO/R9PMeKKHPpe
 8gKjYJaMIGStHYG9to81bZv+tT5tn6ZNLzRwGEWZNy7EZhSP19nN6MAZele5IQKlaJT+WNaN4Gc
 86qpKuaNaSqSOmWLzKm1SuHs=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c54dc25677be66ed;
	Thu, 24 Dec 2026 10:41:53 +0000
X-Mizu-Trace-ID: c54dc25677be66ed
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/2] iio: imu: Add driver for QST QMI8658C
From: Siratul Islam <siratul.islam@linux.dev>
To: Albert Wong <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
References: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
 <20261223-qmi8658-v2-v4-2-906a33f141f3@yosoro.hk>
Date: Thu, 24 Dec 2026 16:41:42 +0600
Message-Id: <179810890284.2769.16108000460076446546.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798108907; l=562;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=tX6WoxELkiFKUvyHHA0R2qu3ZwOXlRzTwYc0tbuJMAY=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBBR0GxewTu+/ovFWXWhkHnGV6hhUCd2alE8hnPowc09xMM9OEtm2UMSZGVjVF78kOMNCM2UQQO
 0ATUctO3/hgI=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Wed, 23 Dec 2026 18:28:16 +0800, Albert Wong <nanami@yosoro.hk> wrote:
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads along
> with scale, shared 6DOF ODR configuration, and mount-matrix.
> 
> This initial submission covers I2C direct-mode reads and keeps both
> sensors enabled while bound; hardware FIFO buffering and runtime PM are
> left for follow-up patches.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

