Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230537;
	b=tRyYOyubWA9xtGyar5LGgfMjX6eNGKWAUsK+bJJ3lqSq8jzPQXp5QGM3jmWytwxtR8wq
	 K7bFlPRQJSL/yi4vdEkIEw2EguEPunrqcviTjvMuV1Dw47Kzg3+zTBNMcoJzTqCBmx0xi
	 012grfFBFCYZ1VqHD+J2qKDGf/MTNkZIKpEq5cdthZFbxcE+fYhNv8A9rtMJZQMFbbUBV
	 krxwSl/k4qiu3IEHcUJAaUy4FybJyzAswAQJbv3cRkIiWOkx6Q2Q1zQIYbM745VqywXAX
	 /wOcdY2n/9djvFySNj/QSfhHiyFZSjgWw+i1jzrrYy6winkXCqQXjvwAshCsheAHyjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230537;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=e8on5yaxqFnO35Iv1VLMpemv16BcYNmxuT3Lo/KZWb9zntDhik3PAHCj/yqeRIdqaww6
	 NVAu1iILM4ppHr9I/NYkX2463rGA+LnsbBw74Y2+5sZs5KPOzyY9wpqf7X4mxDknLZymA
	 FqQM/0Lm4lz+42CvLZcmyxRSYnrpxnW0Lc+8UNI9Rgi9HXxt8uBP1Z5e5dh8KpLcdnI4O
	 riNCp6MiQdYRo2OPIVGCXTsdTjwMa13suk0Yfm5CLXxpNsHsb5Q+N4TPZrlNZYx0o7oQp
	 GZwDwAsqzB7vNnkzJ2b5wUXGyNlyXkz2UwZenRVIhoA0k9eREBUn26kKV/9+0+7qYKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ7rE1MS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0417606A327;
	Mon, 14 Dec 2026 06:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ7rE1MS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230537;
	b=3ZzLa3Y5VInKdXsXps8uU0+eIB2m2lLV4fkr5h7eoB+AxD+mk2rKVSdFCd54G75WPojK
	 PF9p7EpafMxvcbFgTerjzhGv2/E+80CW1lMaBM0yn17NJ5vUqkP8UQ0tq42kMYatxqIYH
	 Pq9srA+eTUB9X3b9CQSAY0ckh2Rj3iwh5739KwszOFHNqfgqBJRAObP9tUb+XW2nx8J0Q
	 ahJoXq7XPRQMvPDUKA8DaA8ZiKKCjCpTs8XvhjI6LnnFTY+j14G8/e4quF1HykIZM7vrQ
	 L6N8bjCg2of8qQyw+jFlOIXdRJr6Tn+XFJh9n6hkHqDbGaADwspOO304uegAIalcl5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230537;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=OcAqMumQLobfov7hzqdecGxB+9Rmj2umh6ThKrdh15vq5yBNFeK28F8o3iVhts8u7bG9
	 O0PHdH4zccjk/9yQy94Z7jBs1aLv9sCY3FYBTHtEx4idIoEAfKN+ftYFEy8d81LQ2R7NX
	 MHvpMfIN9sv2LxeNYdovvuetQA3viCRkIFDqJauE3ohoG73E1m09BrnC+NWsSyB/4K2Ze
	 WynRYqsVWEXjYrc3fDSOTHqX0exhTAybNDsGmrJdVvX9f4jDrzpYqvH51O46qqnQMZGtQ
	 hJTdejYO8XzhrYsD9Z9PUq0zj1IVcezmTUCu/uL/reJBIpSv8093IKHs7li1zBYSXsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D80361F00936;
	Mon, 14 Dec 2026 06:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230537;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hQ7rE1MSGrDCgxkKYUr2/MPf4p3u4KqDwvYMi8gdiSG5eVzoNWTJPtsfOTtqWxvqA
	 R41AcRIxAXhG4jVXc6WJfC/tpgX6TK/VpxIPoqdwFG5j/cBS+UUF54lHDQH/hDsQkj
	 g4rQCGuIVJzMVib75Qo9wQPVj7npwpkT7Hv2/R4Sle0xfzrCHJerLLj7d1IpvShYda
	 3Njzpmmj1pREQY/xwNWRO9X5q59YfJ8AKMnCI8vddTIBJMDyg1zrSV34G+GTaJuwYL
	 RivOH0VHnxIQaO7UbcpMR2z1R50EbIK4iGdY49L4FOlaECazTiy75BwJl9o4d7JdRC
	 W5bF18iZ8wlAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65C48539E4;
	Mon, 14 Dec 2026 06:42:16 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 07:42:15 +0100
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Document Motorola Moto G5S
 (montana)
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
Message-Id: <20261214-b4-montana-dts-v3-1-865f84ac41c8@proton.me>
References: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
In-Reply-To: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230534; l=688;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=yaYJ5OMhus9ccgUpwBlSzzDjKa445d+0XU07jogVWm8=;
 b=Z9G979BGNgyPY4Urp2zC77NJY5qdSBCp4o6v7vSkN91p8BYwXVKZd4BTwd5c0Pn0qnUwQtfd9
 PifrVYb3VMlC5pWmvlxJclpEYZ7trV04I6sEOit7QcLvqMimhpk1Smq
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the motorola,montana compatible for the Motorola Moto G5S,
based on the MSM8937 SoC.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557c..d4d56e5a3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -295,6 +295,7 @@ properties:
 
       - items:
           - enum:
+              - motorola,montana
               - xiaomi,land
           - const: qcom,msm8937
 

-- 
2.56.1


