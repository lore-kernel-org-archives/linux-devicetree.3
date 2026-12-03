Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305214;
	b=kZ91M5r1aqGppu/2W1leFzjFHq9KDC4vCeuEdFbUQlkRrddFgCdJf5Z8r5M8nTF5R7rr
	 PMr5T1rjmwD4aZyThPckT0jsm1HZ5qEsN4CAR+TLOs08hU4YNU1QdQKOFTwaRZJX5+mOW
	 sx/UliZpCo3kHIHXPNDXjhxJC0PXnoXYAOhnPcTBcs4XgqUa/dh6Vnxmg9/ZkLFN5vA9X
	 PfrVBa35HsVkDkKXfLvMKLbjiBpnryFuuNk3iw7vYZQr3hGoDd6wI+j+Y4bE4e3oFg9EB
	 S/7b+UAGnXXKScGPrfji7M+wnMq2IAsfKI0LwHOZvGxnLBTs4WF+a+LMcLndaLbNvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305214;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZxBvWvig6xaflynt3HrVqXrpnK8uJT4MBwpFdMjPeFg=;
	b=bYtCIKYHp6i1kqcRjQEssjgqWBJHa/HydQjD6wHhauINgbElr8BCdMz4EwUF1j7vg6Cc
	 hDEzf5IvNUeZOmYlzqUvUrxucllEfgxVQjb4iAX1pNjaMevNm4zHXgklUNp12+4+RfdOc
	 6n+NGbtpDJYp1X5Z6Aoo1huj5u8Hqonnjm7aJ4+p6ndZLY6KcohJK8ZP8v6hAmOaZKfgX
	 JiTLp3yB2YyFz5CF0WaXSX7KNury44HFGmRMVeALHGXVWlLi2m/AdwdcoAzVppFROG3Ue
	 RQSF4Y1JKxp73iRS9+SOs9k+bycU2u+Za4STmWGCLauXVT/EzcYdjd21xyYQBZUQcnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7yEdKHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3399606A333;
	Thu,  3 Dec 2026 13:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7yEdKHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2171F000C1;
	Thu,  3 Dec 2026 13:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305214;
	bh=ZxBvWvig6xaflynt3HrVqXrpnK8uJT4MBwpFdMjPeFg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=J7yEdKHegkx4dYjA+fE2blaNl7pYDlZzK+CNery2OFkFd8f05BsCqzrNqVGtShGCh
	 c1FvI1ZvXSw6MKaM+d0Zl3TJrkl1SLRit2fQpEH0zmiWM5FvcPwesW5PWrZoMwdHSY
	 S+DK2unII14k6/uRL+mQoXrn3KoWtodJMESbMECj22Lw15ZGqzkRyebV7zDsziJekY
	 eY6KjJtwrhqx6bdfolnry5iOoyUsI+JjztQzh0w0LsNBBOxiRWA1Q8v2+KbTPey4uI
	 r3l/NMYyF4F1K+qkdXjlk4al6bZqYoG5nTg4+LL7FBC8jKL+CxEvPw19P73LSJZv3O
	 oTWJtH+wy2cjw==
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
Subject: Re: [PATCH v2 1/2] dt-bindings: firmware: qcom,scm: Document SCM
 on Seca SoC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Praveen Talari <praveen.talari@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <cfe9dc6360c2af11d0115c8a2ac62e829c61f715.1796219194.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
 <cfe9dc6360c2af11d0115c8a2ac62e829c61f715.1796219194.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:40:10 +0100
Message-Id: <179630521075.127483.2821077139106016069.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 19:16 +0530, Yadu M G wrote:
> Add qcom,scm-seca compatible string for the secure channel manager
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
> index 40a267c54b00..c52ece62c9bb 100644
> --- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
> +++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
> @@ -70,6 +70,7 @@ properties:
>            - qcom,scm-sdx55
>            - qcom,scm-sdx65
>            - qcom,scm-sdx75
> +          - qcom,scm-seca

Confusing - not secaau like in some other patches? Anyway, this is
incomplete. You miss SoC stuff - boards, DTSI, bindings for the
SoC/board.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
