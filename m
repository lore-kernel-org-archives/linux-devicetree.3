Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056247;
	b=yPd7czk7okBZw8s57/y+u/NvJj3UT7ITVIf+6z0PQ59QKKttKZVJhUfk4h5ZcE3JktCp
	 ExH44f2YyVe8TmaQDtbSDxxyy7rIH6Q8kPSVDG4Yn883Qh+UZW/8QXpOXuqFOida/umwA
	 3M0idL7k9aeKiTDgCZxUyLiMcjWU/NZqP4VON6rXk58jZ1prZdhMhMVNDbpyHcb5CX5VM
	 bwLjJrRiZ2DGzUAzQNOqdqw9x4QSfIuwNIfk77hfrtpqvjTwjnER0IP3W8ERyrso+bJh4
	 BOtUg0MP/2iKhHCBytMlGhLVsZ3lIWzBzz/zLFYZSItefiPJKDjI+MQPit37Za779Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
	b=KFM8FVqESXmsk8XwJe2O+zV93Bk0STDQQyPTbQ4c3jW+tlKhrTjXAXmQcA0O9AT4ypB6
	 eCN6sz5nKmMXiX38iTIoo1IbEYPafTQfc0hqMi0fgCVfrQDPtRBcE+ZY8IucaqwI9qCrc
	 gTqQpMOqO/GybUP91TdmERFK4LRh1lr2Ozkf5/ZPiIksWPenfJi1TOvLtZSgz0QnJ2ozw
	 Zi4xwASssteskE/JBi+Huifj8yXW377lTOLXSFoTcC5ZWXgi5Rn5xfLb++u8MlbGOUBhK
	 lMIk0KW0T+Tkg291WGX1nGa/iDcuxZPFx95dw0r8TG6GxSXY5IKO56N23mn8JOqRsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F8E606A693
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F8E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so87605335e9.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056245; x=1796661045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=AE+cmXLB8wtIR1A2X5yL398UHAug3ggXt4cbgpYFDwHmk4wXYu76p/FVps38CBtcAH
         oEwto172ykWwROOqF7fX3ut09NJyD39bZ8tP2hP9Lultza1/okdyPXTUy7ftNlB+6Lih
         yy5PwdGffUuQovDYnH4x5ObcBqiZ6tP7o4kkp6nzGa7BWsqjgp1jj9KiL6sRrkscwFfO
         +ebNEATr53Zh+w/maegK2dmlMe8b7m2JWJcb+iwT6pBMo/ZmYqhl6b4JciC2JsJewWx6
         8x+hmIZHqjeGh+IDAhidCia7o5Z/5OY2zL3e5KQJKoO+F8JshB+HqocLhrCRXdgcxeDD
         wT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056245; x=1796661045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=eO0E1gwMgay4aBXDVL/bLMXraWeF9b5ahKgyosf8SPJsxJ2P+zKs5sLdJN2U66PlfG
         0jgNcZ2IPwICM6CIJMB+YsBKc6PKJBd/y4tRhlnvJpC7cGOaNBCwRW6sgAKdJ0rEJS+j
         4lHUhdaoDsDb+8H5qAYYNKCbzF/DVNl29sWw9Kf3TBVwcZoinwKFYAMV7aa5Rime9gO4
         qJww25a81wkVju6f3EX4NW/22hMGklUHU1zt4U0brjyPXyiPoJU+G61l/MfW3paY40s+
         LWcNnjf4FvjQgD56JvX3rA3fFIkuJ86DchY9XqAWhMGLmxDYL7/LZj7wdAlzMN4Q8A2O
         caZQ==
X-Forwarded-Encrypted: i=1; AL+hErEnWGbeinYF1GjAwrnI4tVPcc5ZLZV67d99FZStdcGOqE6/cyrhE1rqSiDVtvcP/TQQivmvEJ3/O4bJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8fqBTqulExI/3rN/3f4J9L+m1jKyeGj5fXraiDAW/nqSQdSuWT
	/8GGZq0BSjMQZQOHh7p05ADofqhRT4Fgg6pkCCdo6FAt76qpRkuP4cnCXCQ3PHUJDkY=
X-Gm-Gg: AZFdTZdGFfyQ51VnHXlaqWwXWF39z4kRC1tnhB+LVkF0KFRwByGm54Xqq4+7Ob69RS3
	oAM57XZvmrW7x5cnJqX1vdYH4S9xn+l3kX3ugk2Ul7jwur+b06r9VsfQ+R6HpYplk4+wFznhxc8
	jyKB0kQgjEjqy2SKpslDm0iNsW/eVuoiiN9miXt0JZZkS7uWbQJLp57IzBySSPV+sjTCZHWBGC9
	65zyhY8xB7wQyMP/Ppem/AhhknguO0E6zlWgL2XXYhBXbz7ZAax+T6oUM+Ezc8fl+Qak06Gg1p9
	fL6HESKb/yCeqGQnYlByDl6fKh9K2xUSR/pOlWXSn3l/MlJJ2dknBERMgAs0w85nhhaVD1kG2PK
	zXzA9INuj9dkMEPAiOAyFXaItHRPBjJ041k8epGM4HCi2mHyUXEUikFy1vO4wpCih+7FPu7tyhZ
	wqcpsfa7yqJhrfzsM72Z1oNhm+w7PJWwiXwA5+XxW27Unj7P5gCuG9jU87+erR2Qk6286JdSV6r
	bFpxg47BxpmRRMGiuSbEGXt15Mtv+VdU+uEGRUEdIONp4ww6iW4sxA8F7yZa11n0neEz8VYiO05
	Kl6RzccIPrvdOv/cJaiGR+Q46PeFvKBetAozkvJFJ0ybH9Q6XjY=
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr634034325e9.9.1796056245088;
        Mon, 30 Nov 2026 08:30:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:37 +0100
Subject: [PATCH v8 3/5] units: Add MICROOHM_PER_MILLIOHM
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=752;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cnsE6Rty2kHjp5UHfqBxfMJnIeP4xl6QvSVOiuFliMw=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSv53dmZh1c9YksEUkjHjcVVIerLXEytuJ7fgSN
 D3zkeoGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krwAKCRB33NvayMhJ0fyDD/
 98EVWyYIRaULr6/U3FxFPwFYT+EN0Kzg7TbaKuPjteQNRSdBa4FgUOkEfhUZ9bH03gcXbv6jHe8Two
 5TFVF3JbnieR6A2fFSWir0KKFal/Wuc5OFANL46YBUkSdvGBJAtJmkG2sifQbpZLaVyPUUVbuTXM2h
 AkxW3Vq44tdgRnBUoKe05EDvCNX1AXHOd/nf7ghXURUfs0L350mv9paZgGhVarA40vluk5+eS3LQAH
 HOflfHG2G5RGX9x+1YtCDKIqhiBWqSfYnz+zXJaHYJ9ALdcmFWjJB1DWvULrkNFesICy8jrt2yhXh1
 fJKHNd6uYheWlDzz3t/RlwuX/5OYj7OHUGpm7ooaAwAy0cpofism4FpFW3jj7OaVYvx931kQGBVecj
 efKr/8NXM5uD5oeQGa0Bs0KPH5t8gRXP5evPRBD/PHQrRiq77l1fo7M3zYv8LFrDkYDEpSgTqAt93Z
 IlbsKPn/f9x82Hz/HBoY7MVNoTlhwHP8cj1HNMVOSByzEG9Yev/dQGmwTcBQP2gEUesH0ahRXp0Mby
 vZvHRMNR2bPlLK5L4RgXZy76AA4cijatO+klmB+LpjFN2JCVVJPAPQrrAVsnEifGLHw07hF/mtkVU/
 32rPNBjM1FSR4Vtc/Di68AfULjtax4TayhfwLq0dyOjoEdrRAIus8AuqrNdQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MICROOHM_PER_MILLIOHM macro to units.h to support resistance
unit conversions.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/units.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/units.h b/include/linux/units.h
index c6d78988613a..784a2b6f57d9 100644
--- a/include/linux/units.h
+++ b/include/linux/units.h
@@ -60,6 +60,8 @@
 #define MICROJOULE_PER_JOULE	1000000UL
 #define NANOJOULE_PER_JOULE	1000000000UL
 
+#define MICROOHM_PER_MILLIOHM	1000UL
+
 #define BYTES_PER_KBIT		(KILO / BITS_PER_BYTE)
 #define BYTES_PER_MBIT		(MEGA / BITS_PER_BYTE)
 #define BYTES_PER_GBIT		(GIGA / BITS_PER_BYTE)

-- 
2.34.1

